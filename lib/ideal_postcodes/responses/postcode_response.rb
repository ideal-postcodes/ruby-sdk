# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Responses
    # Postcode Response
    class PostcodeResponse < Model
      # All addresses listed at the postcode.
      #
      # @return [Array<Types::AddressListItem>]
      def result = read("result") { |v| v.map { |item| Types::AddressListItem.from_hash(item) } }

      # @return [Integer]
      def code = @hash["code"]

      # @return [String]
      def message = @hash["message"]

      # @return [Integer]
      def page = @hash["page"]

      # @return [Integer]
      def limit = @hash["limit"]

      # @return [Integer]
      def total = @hash["total"]
    end
  end
end
