# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Responses
    # Place Search Response
    class PlaceResponse < Model
      # @return [Integer]
      def code = @hash["code"]

      # @return [String]
      def message = @hash["message"]

      # @return [Types::PlaceResult]
      def result = read("result") { |v| Types::PlaceResult.from_hash(v) }
    end
  end
end
