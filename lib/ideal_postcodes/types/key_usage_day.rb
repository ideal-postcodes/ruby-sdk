# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # KeyUsageResultDailyCountItem
    class KeyUsageDay < Model
      # @return [String]
      def date = @hash["date"]

      # @return [Integer]
      def count = @hash["count"]
    end
  end
end
