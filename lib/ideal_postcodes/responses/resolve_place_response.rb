# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Responses
    # Place Resolution Response
    class ResolvePlaceResponse < Model
      # @return [Integer]
      def code = @hash["code"]

      # @return [String]
      def message = @hash["message"]

      # A geographical place: an administrative division, capital or seat of administration city
      # drawn from GeoNames. `GET /places` returns a suggestion for each match and `GET
      # /places/{place}` resolves a suggestion id to the full place. `native` holds the underlying
      # GeoNames record.
      #
      # @return [Types::Place]
      def result = read("result") { |v| Types::Place.from_hash(v) }
    end
  end
end
