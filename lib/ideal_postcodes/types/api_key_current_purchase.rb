# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # API Key Batch Purchase
    class ApiKeyCurrentPurchase < Model
      # `string` or `null` The date when this purchase will expire in simplified extended ISO format
      # (ISO 8601). This is typically 365 days from the time of first use. This field will be `null`
      # if the purchase has not yet been used.
      #
      # @return [String, nil]
      def expires = @hash["expires"]

      # Number of procured lookups from this purchase.
      #
      # @return [Integer]
      def purchased = @hash["purchased"]

      # Number of consumed lookups off this purchase.
      #
      # @return [Integer]
      def consumed = @hash["consumed"]
    end
  end
end
