# frozen_string_literal: true

# The API's view of a provider's ProviderItem::AccountFlow account setup, in
# the shape ProviderConnectionSetup reads. Subclasses name the connection
# attributes the API accepts and build the item as the web controller does.
class ProviderItem::AccountSetup
  SELECTION_MODE = :typed

  def self.create(family, attributes)
    item = family.public_send(association).build(attributes)
    item.name = I18n.t("#{provider_key}_items.default_connection_name") if item.name.blank?
    item.sync_later if item.save
    item
  end

  def self.declaration
    @declaration ||= Provider::Factory.connection_declarations.find { |declaration| declaration[:type] == name.deconstantize }
  end

  def self.provider_key = declaration[:key]
  def self.association = declaration[:association]

  attr_reader :item

  def initialize(item)
    @item = item
  end

  def import_accounts
    flow.import_accounts_with_user_facing_error
  end

  def unlinked_accounts
    flow.unlinked_provider_accounts
  end

  def account_type_options
    flow.displayable_account_type_options
  end

  def subtype_options
    flow.subtype_options
  end

  # The setup form preselects "skip" for every account.
  def suggestion_for(_provider_account, _inferred = nil)
    {}
  end

  def institution_name_for(_provider_account)
    item.institution_display_name
  end

  def complete!(account_types:, account_subtypes:)
    result = flow.complete_setup!(account_types: account_types, account_subtypes: account_subtypes)
    { created_accounts: result.created_accounts, skipped_count: result.skipped_count, failed_count: result.failed_count }
  end

  private

    def flow
      @flow ||= "#{item.class.name}::AccountFlow".constantize.new(family: item.family, item: item)
    end
end
