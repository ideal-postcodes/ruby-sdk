# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Responses
    # Address Resolution Response (GBR)
    class GbrResolveAddressResponse < Model
      # @return [Integer]
      def code = @hash["code"]

      # @return [String]
      def message = @hash["message"]

      # The standard Ideal Postcodes address, which maps both UK and International addresses.
      #
      # @return [Types::Address]
      def result = read("result") { |v| Types::Address.from_hash(v) }
    end
  end
end
