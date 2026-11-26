# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # API Key Monthly Limit
    class ApiKeyMonthlyLimit < Model
      # `number` or `null`. The monthly lookup limit currently set on your key. `null` means the
      # limit is currently disabled.
      #
      # @return [Integer, nil]
      def limit = @hash["limit"]

      # Number of lookups performed this month which count towards your monthly limit.
      #
      # @return [Integer]
      def consumed = @hash["consumed"]
    end
  end
end
