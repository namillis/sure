# frozen_string_literal: true

class LunchflowItem::AccountSetup < ProviderItem::AccountSetup
  def self.permitted_attributes
    %i[name sync_start_date api_key base_url]
  end

  def institution_name_for(lunchflow_account)
    lunchflow_account.institution_metadata.to_h["name"].presence || super
  end
end
