# frozen_string_literal: true

require "test_helper"

class Api::V1::TransactionAttachmentDownloadsTest < ActionDispatch::IntegrationTest
  include EntriesTestHelper

  setup do
    @user = users(:family_admin)
    @family = @user.family
    @account = @family.accounts.first
    @account.update!(owner: @user)
    @transaction = create_transaction(account: @account, amount: 25, name: "Receipt").entryable

    @user.api_keys.active.destroy_all
    @api_key = create_key(@user, [ "read_write" ])
    @read_only_api_key = create_key(@user, [ "read" ])
  end

  test "downloads the file with an API key" do
    attachment = attach_pdf

    get api_v1_attachment_url(attachment), headers: api_headers(@read_only_api_key)
    assert_response :success
    assert_equal "application/pdf", response.media_type
    assert_equal "%PDF-1.4 receipt", response.body
    assert_match(/\Ainline/, response.headers["Content-Disposition"])
  end

  test "download can be sent as an attachment" do
    attachment = attach_pdf

    get api_v1_attachment_url(attachment, disposition: "attachment"), headers: api_headers(@read_only_api_key)
    assert_response :success
    assert_match(/\Aattachment/, response.headers["Content-Disposition"])
  end

  test "download requires authentication" do
    attachment = attach_pdf

    get api_v1_attachment_url(attachment)
    assert_response :unauthorized
    assert_not_includes response.body, "%PDF"
  end

  test "a read_only share can download" do
    attachment = attach_pdf
    viewer = shared_user("read_only")

    get api_v1_attachment_url(attachment), headers: api_headers(create_key(viewer, [ "read" ]))
    assert_response :success
  end

  test "download returns 404 for another family's attachment" do
    foreign = other_family_transaction
    foreign.attachments.attach(io: StringIO.new("secret"), filename: "secret.pdf", content_type: "application/pdf")

    get api_v1_attachment_url(foreign.attachments.first), headers: api_headers(@api_key)
    assert_response :not_found
  end

  test "download returns 404 for an account the user cannot access" do
    attachment = attach_pdf
    outsider = User.create!(family: @family, email: "outsider-#{SecureRandom.hex(4)}@example.com",
                            password: "Password123!", password_confirmation: "Password123!", role: "member")

    get api_v1_attachment_url(attachment), headers: api_headers(create_key(outsider, [ "read" ]))
    assert_response :not_found
  end

  test "download returns 404 for a malformed id" do
    get api_v1_attachment_url("not-a-uuid"), headers: api_headers(@api_key)
    assert_response :not_found
  end

  test "transaction json lists attachments" do
    attachment = attach_pdf

    get api_v1_transaction_url(@transaction), headers: api_headers(@read_only_api_key)
    assert_response :success

    attachments = JSON.parse(response.body)["attachments"]
    assert_equal [ attachment.id ], attachments.map { |a| a["id"] }
    assert_equal api_v1_attachment_url(attachment), attachments.first["url"]
  end

  test "transaction index lists attachments" do
    attach_pdf

    get api_v1_transactions_url, params: { per_page: 100 }, headers: api_headers(@read_only_api_key)
    assert_response :success

    row = JSON.parse(response.body)["transactions"].find { |t| t["id"] == @transaction.id }
    assert_equal 1, row["attachments"].length
  end

  test "transaction index does not query attachments per row" do
    selects = ->(&block) do
      count = 0
      counter = ->(*, payload) { count += 1 if payload[:sql].start_with?("SELECT") && payload[:name] != "SCHEMA" }
      ActiveSupport::Notifications.subscribed(counter, "sql.active_record", &block)
      count
    end
    list = -> { get api_v1_transactions_url, params: { account_id: @account.id, per_page: 100 }, headers: api_headers(@read_only_api_key) }

    attach_pdf
    one = selects.call(&list)
    3.times { |i| create_transaction(account: @account, amount: 1, name: "More #{i}").entryable.attachments.attach(io: StringIO.new("%PDF-1.4 x"), filename: "x.pdf", content_type: "application/pdf") }
    four = selects.call(&list)

    assert_equal one, four
  end

  private

    def create_key(user, scopes)
      key = ApiKey.create!(user: user, name: "Key #{SecureRandom.hex(3)}", scopes: scopes,
                           display_key: "test_#{SecureRandom.hex(8)}", source: scopes.include?("read_write") ? "web" : "mobile")
      Redis.new.del("api_rate_limit:#{key.id}")
      key
    end

    def shared_user(permission)
      user = User.create!(family: @family, email: "#{permission}-#{SecureRandom.hex(4)}@example.com",
                          password: "Password123!", password_confirmation: "Password123!", role: "member")
      AccountShare.create!(account: @account, user: user, permission: permission)
      user
    end

    def other_family_transaction
      family = Family.create!(name: "Other", currency: "USD", locale: "en", date_format: "%m-%d-%Y")
      account = family.accounts.create!(name: "Other checking", balance: 0, currency: "USD", accountable: Depository.new)
      create_transaction(account: account, amount: 10, name: "Foreign").entryable
    end

    def attach_pdf(name: "receipt.pdf")
      @transaction.attachments.attach(io: StringIO.new("%PDF-1.4 receipt"), filename: name, content_type: "application/pdf")
      @transaction.attachments.order(:created_at).last
    end
end
