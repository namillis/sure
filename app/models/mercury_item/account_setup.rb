# frozen_string_literal: true

class MercuryItem::AccountSetup < ProviderItem::AccountSetup
  def self.permitted_attributes
    %i[name sync_start_date token base_url]
  end
end
