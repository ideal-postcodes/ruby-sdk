# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # No Address Match
    class GbrCleanseNoMatch < Model
      # Originally submitted query
      #
      # @return [String]
      def query = @hash["query"]

      # Nearest matching address
      #
      # @return [Hash{String => Object}, nil]
      def match = @hash["match"]

      # @return [Integer]
      def count = @hash["count"]

      # @return [Integer]
      def fit = @hash["fit"]

      # @return [Integer]
      def confidence = @hash["confidence"]

      # @return [String]
      def organisation_match = @hash["organisation_match"]

      # @return [String]
      def premise_match = @hash["premise_match"]

      # @return [String]
      def postcode_match = @hash["postcode_match"]

      # @return [String]
      def thoroughfare_match = @hash["thoroughfare_match"]

      # @return [String]
      def locality_match = @hash["locality_match"]

      # @return [String]
      def post_town_match = @hash["post_town_match"]
    end
  end
end
