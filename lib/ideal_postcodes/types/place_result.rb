# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # PlaceResponseResult
    class PlaceResult < Model
      # List of up to 10 matching places
      #
      # @return [Array<Types::PlaceSuggestion>]
      def hits = read("hits") { |v| v.map { |item| hydrate_hit(item) } }

      private

      def hydrate_hit(value)
        Types::PlaceSuggestion.from_hash(value)
      end
    end
  end
end
