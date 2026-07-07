# frozen_string_literal: true

module Businesses
  class EarningsResponse < Spike::Type
    def id         = attribute(:id, _String)
    def name       = attribute(:name, _String)
    def currency   = attribute(:currency, _String)
    def earnings   = attribute(:earnings, _Array(EarningsYear))

    class EarningsYear < Spike::Type
      def year = attribute(:year, _Integer)
      def q1 = attribute(:q1, _Integer)
      def q2 = attribute(:q2, _Integer)
      def q3 = attribute(:q3, _Integer)
      def q4 = attribute(:q4, _Integer)
    end
  end
end
