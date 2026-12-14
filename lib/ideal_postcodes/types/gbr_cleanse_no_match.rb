# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # No Address Match
    #
    # Returned only when the input is too short to search or the search finds no candidate. Free.
    # Weak input usually returns an Address Match with low scores instead.
    class GbrCleanseNoMatch < Model
      # Always an empty string on a no-match
      #
      # @return [String]
      def query = @hash["query"]

      # Always null. The input was too short to search or the search found no candidate
      #
      # @return [Hash{String => Object}, nil]
      def match = @hash["match"]

      # Always 0
      #
      # @return [Integer]
      def count = @hash["count"]

      # Always 0
      #
      # @return [Integer]
      def fit = @hash["fit"]

      # Always 0
      #
      # @return [Integer]
      def confidence = @hash["confidence"]

      # Always NO_MATCH
      #
      # @return [String]
      def organisation_match = @hash["organisation_match"]

      # Always NO_MATCH
      #
      # @return [String]
      def premise_match = @hash["premise_match"]

      # Always NO_MATCH
      #
      # @return [String]
      def postcode_match = @hash["postcode_match"]

      # Always NO_MATCH
      #
      # @return [String]
      def thoroughfare_match = @hash["thoroughfare_match"]

      # Always NO_MATCH
      #
      # @return [String]
      def locality_match = @hash["locality_match"]

      # Always NO_MATCH
      #
      # @return [String]
      def post_town_match = @hash["post_town_match"]
    end
  end
end
