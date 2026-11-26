# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # Place
    #
    # A geographical place: an administrative division, capital or seat of administration city drawn
    # from GeoNames. `GET /places` returns a suggestion for each match and `GET /places/{place}`
    # resolves a suggestion id to the full place. `native` holds the underlying GeoNames record.
    class Place < Model
      # Globally unique internally generated identifier for a place
      #
      # @return [String]
      def id = @hash["id"]

      # Indicates the provenance of a place.
      #
      # @return [String]
      def dataset = @hash["dataset"]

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

      # Language represented by 2 letter ISO Code (639-1)
      #
      # @return [String]
      def language = @hash["language"]

      # The longitude of the address or postcode (WGS84).
      #
      # @return [String, Float]
      def longitude = @hash["longitude"]

      # The latitude of the address or postcode (WGS84).
      #
      # @return [String, Float]
      def latitude = @hash["latitude"]

      # Native representation of a place
      #
      # @return [Types::GeonamesPlace, Hash{String => Object}, nil]
      def native = read("native") { |v| hydrate_native(v) }

      private

      def hydrate_native(value)
        Union.hydrate(
          value,
          [
            [
              Types::GeonamesPlace,
              { "dataset" => ["geonames"] },
              %w[
                id dataset geonameid name asciiname alternatenames language latitude longitude
                feature_class feature_code country_code country_iso cc2 admin1_name admin1_geonameid
                admin1_code admin2_name admin2_geonameid admin2_code admin3_code admin4_code
                population elevation dem timezone modification_date
              ]
            ]
          ]
        )
      end
    end
  end
end
