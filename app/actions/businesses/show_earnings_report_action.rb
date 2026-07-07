# frozen_string_literal: true

module Businesses
  class ShowEarningsReportAction < Spike::Action
    repository_for Business

    responds_with Businesses::EarningsResponse

    def call
      business = business_repository.find(params[:business_id])

      Businesses::EarningsResponse.new(
        id: business.id,
        name: business.name,
        currency: business.earnings_currency,
        earnings: business_repository.quarterly_earnings(params[:business_id]).map do |year, quarters|
          { 
            year:, 
            q1: quarters.q1, 
            q2: quarters.q2, 
            q3: quarters.q3, 
            q4: quarters.q4 
          }
        end
      )
    end
  end
end
