# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # API Key Individual Limit
    class ApiKeyIndividualLimit < Model
      # `number` or `null` Limit set on the number of lookups that can be performed from a single IP
      # address. `null` means the limit is currently disabled.
      #
      # @return [Integer, nil]
      def limit = @hash["limit"]
    end
  end
end
