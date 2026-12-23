# frozen_string_literal: true

class BrexItem::AccountSetup < ProviderItem::AccountSetup
  def self.permitted_attributes
    %i[name sync_start_date token base_url]
  end

  # Normalized as BrexItemsController#item_params does.
  def self.create(family, attributes)
    attributes = attributes.dup
    attributes[:token] = attributes[:token].to_s.strip if attributes[:token].present?
    if attributes.key?(:base_url)
      attributes[:base_url] = attributes[:base_url].to_s.strip
      attributes[:base_url] = nil if attributes[:base_url].blank?
    end
    super(family, attributes)
  end

  # The setup form preselects Credit Card for cards and Depository otherwise.
  def suggestion_for(brex_account, _inferred = nil)
    { accountable_type: brex_account.card? ? "CreditCard" : "Depository" }
  end
end
