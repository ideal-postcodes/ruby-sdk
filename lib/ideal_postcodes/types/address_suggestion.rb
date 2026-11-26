# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # Address Suggestion
    #
    # Represents an address suggestion for any address in the world
    class AddressSuggestion < Model
      # Globally unique internally generated identifier for an address
      #
      # @return [String]
      def id = @hash["id"]

      # Address Suggestion to be displayed to the user
      #
      # @return [String]
      def suggestion = @hash["suggestion"]

      # Always an empty object (`{}`). Retrieve the full address with `id`
      #
      # @return [Hash{String => Object}]
      def urls = @hash["urls"]
    end
  end
end
