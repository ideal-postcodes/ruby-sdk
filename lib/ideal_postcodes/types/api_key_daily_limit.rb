# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # API Key Daily Limit
    class ApiKeyDailyLimit < Model
      # `number` or `null`. The daily lookup limit currently set on your key. `null` means the limit
      # is currently disabled.
      #
      # @return [Integer, nil]
      def limit = @hash["limit"]

      # Number of lookups performed today which count towards your daily limit.
      #
      # @return [Integer]
      def consumed = @hash["consumed"]
    end
  end
end
