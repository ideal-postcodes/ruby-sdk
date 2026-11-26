# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Responses
    # Address Autocomplete Response
    class AutocompleteResponse < Model
      # @return [Types::AutocompleteResult]
      def result = read("result") { |v| Types::AutocompleteResult.from_hash(v) }

      # @return [Integer]
      def code = @hash["code"]

      # @return [String]
      def message = @hash["message"]
    end
  end
end
