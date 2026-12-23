# Sends a Sure+ account edit (balance, type details, currency, notes) to
# Api::V1::AccountWritesController; edits of only the fields
# Api::V1::AccountsController#update handles stay with it.
class SurePlusAccountWriteConstraint
  FIELDS = %w[balance subtype currency notes enable_category_matcher accountable_type accountable_attributes].freeze

  def matches?(request)
    account = request.request_parameters["account"]
    fields = account.is_a?(Hash) ? account.keys : request.request_parameters.keys
    fields.intersect?(FIELDS)
  rescue ActionDispatch::Http::Parameters::ParseError
    false
  end
end
