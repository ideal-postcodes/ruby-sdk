# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Responses
    # Address Search Response
    class AddressResponse < Model
      # @return [Integer]
      def code = @hash["code"]

      # @return [String]
      def message = @hash["message"]

      # @return [Types::AddressResult]
      def result = read("result") { |v| Types::AddressResult.from_hash(v) }
    end
  end
end
