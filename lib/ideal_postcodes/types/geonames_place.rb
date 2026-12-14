# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # GeoNames Place
    #
    # The GeoNames record backing a place, as indexed.
    #
    # Only administrative divisions (feature class `A`) and capital or seat-of-administration cities
    # (feature codes `PPLC` and `PPLA*`) are indexed. Historical features (feature codes ending in
    # `H`) are excluded.
    class GeonamesPlace < Model
      # Unique place ID
      #
      # @return [String]
      def id = @hash["id"]

      # Indicates the provenance of a place
      #
      # @return [String]
      def dataset = @hash["dataset"]

      # Unique identifier for GeoNames place
      #
      # @return [Integer]
      def geonameid = @hash["geonameid"]

      # Place name (UTF8)
      #
      # @return [String]
      def name = @hash["name"]

      # Place name (ASCII). Empty string if not available
      #
      # @return [String]
      def asciiname = @hash["asciiname"]

      # List of alternate names for the place
      #
      # @return [Array<String>]
      def alternatenames = read_list("alternatenames")

      # Language represented by 2-letter ISO Code (639-1)
      #
      # @return [String]
      def language = @hash["language"]

      # The latitude of the address or postcode (WGS84).
      #
      # @return [String, Float]
      def latitude = @hash["latitude"]

      # The longitude of the address or postcode (WGS84).
      #
      # @return [String, Float]
      def longitude = @hash["longitude"]

      # GeoNames single-letter feature class (http://www.geonames.org/export/codes.html). Only two
      # are indexed
      #
      # @return [String]
      def feature_class = @hash["feature_class"]

      # Full GeoNames feature code (http://www.geonames.org/export/codes.html)
      #
      # @return [String]
      def feature_code = @hash["feature_code"]

      # 2-letter ISO country code. Empty string if not available
      #
      # @return [String]
      def country_code = @hash["country_code"]

      # 3-letter ISO country code derived from `country_code`. Empty string if the country cannot be
      # resolved
      #
      # @return [String]
      def country_iso = @hash["country_iso"]

      # List of other country codes mapping to this place
      #
      # @return [Array<String>]
      def cc2 = read_list("cc2")

      # Name of first administrative area. Empty string if not available
      #
      # @return [String]
      def admin1_name = @hash["admin1_name"]

      # GeoName ID for first administrative area
      #
      # @return [Integer, nil]
      def admin1_geonameid = @hash["admin1_geonameid"]

      # Fipscode (subject to change to iso code)
      #
      # @return [String]
      def admin1_code = @hash["admin1_code"]

      # Name of second administrative area. Empty string if not available
      #
      # @return [String]
      def admin2_name = @hash["admin2_name"]

      # GeoName ID for second administrative area
      #
      # @return [Integer, nil]
      def admin2_geonameid = @hash["admin2_geonameid"]

      # Code for the second administrative division
      #
      # @return [String]
      def admin2_code = @hash["admin2_code"]

      # Code for third level administrative division
      #
      # @return [String]
      def admin3_code = @hash["admin3_code"]

      # Code for fourth level administrative division
      #
      # @return [String]
      def admin4_code = @hash["admin4_code"]

      # Population at place. Represented as a string as it can be larger than a 32-bit integer
      #
      # @return [String]
      def population = @hash["population"]

      # Elevation in metres. `null` if not available
      #
      # @return [Integer, nil]
      def elevation = @hash["elevation"]

      # Digital elevation model (srtm3 or gtopo30), average elevation in metres
      #
      # @return [Integer, nil]
      def dem = @hash["dem"]

      # The IANA timezone ID. Empty string if not available
      #
      # @return [String]
      def timezone = @hash["timezone"]

      # Date the GeoNames record was last modified
      #
      # @return [String]
      def modification_date = @hash["modification_date"]
    end
  end
end
