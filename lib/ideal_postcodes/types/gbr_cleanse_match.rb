# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # Address Match
    class GbrCleanseMatch < Model
      # Originally submitted query
      #
      # @return [String]
      def query = @hash["query"]

      # Nearest matching address
      #
      # @return [Types::Address]
      def match = read("match") { |v| Types::Address.from_hash(v) }

      # The number of addresses we matched to the input. We return the closest match by default.
      #
      # @return [Integer]
      def count = @hash["count"]

      # A score represented as a number between 1 and 0. Fit compares the address elements present
      # in your query against the matching address elements. It does not incorporate elements you
      # have not presented in the score. A partial address (e.g. 12 Pye Green Road) will have a fit
      # of 1 even though it is missing post town and postcode. Its confidence score will be less
      # than 1, however, because it is missing some crucial elements.
      #
      # @return [Float]
      def fit = @hash["fit"]

      # A confidence score represented as a number between 1 and 0. 1 indicates a full match. 0
      # indicates no complete matching elements.
      #
      # @return [Float]
      def confidence = @hash["confidence"]

      # Match indicator for the organisation
      #
      # @return [String]
      def organisation_match = @hash["organisation_match"]

      # Match indicator for the premise
      #
      # @return [String]
      def premise_match = @hash["premise_match"]

      # Match indicator for the postcode
      #
      # @return [String]
      def postcode_match = @hash["postcode_match"]

      # Match indicator for the street
      #
      # @return [String]
      def thoroughfare_match = @hash["thoroughfare_match"]

      # Match indicator for the locality
      #
      # @return [String]
      def locality_match = @hash["locality_match"]

      # Match indicator for the post_town
      #
      # @return [String]
      def post_town_match = @hash["post_town_match"]
    end
  end
end
