# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # AddressResponseResult
    class AddressResult < Model
      # List of matching addresses
      #
      # @return [Array<Types::AddressListItem>]
      def hits = read("hits") { |v| v.map { |item| Types::AddressListItem.from_hash(item) } }

      # @return [Integer]
      def total = @hash["total"]

      # @return [Integer]
      def limit = @hash["limit"]

      # @return [Integer]
      def page = @hash["page"]
    end
  end
end
