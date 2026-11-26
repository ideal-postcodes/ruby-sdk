# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # Place Suggestion
    #
    # Represents a possible place given an autocomplete query.
    class PlaceSuggestion < Model
      # Unique identifier for place
      #
      # @return [String]
      def id = @hash["id"]

      # Place name
      #
      # @return [String]
      def name = @hash["name"]

      # Longer form description of the place.
      #
      # @return [String]
      def descriptive_name = @hash["descriptive_name"]

      # 3 letter country code (ISO 3166-1)
      #
      # @return [String]
      def country_iso = @hash["country_iso"]
    end
  end
end
