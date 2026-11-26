# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # Belgium FOD BOSA Address
    #
    # A Belgian address from BeSt Address, the open address register published by FOD BOSA (Federal
    # Public Service Policy and Support), covering Flanders, Wallonia and the Brussels Capital
    # Region. Each address carries its street, house number and, where one exists, box number, the
    # municipality (`municipality_id` is the NIS code), `postcode`, `region_code` and coordinates in
    # both WGS84 (`epsg_4326_*`, mirrored as numeric `latitude` and `longitude`) and Belgian Lambert
    # 72 (`epsg_31370_*`, in metres). Street, municipality and post town names come in Dutch, French
    # and German. FOD BOSA publishes around 6.6 million current addresses and refreshes them weekly.
    #
    # Conventions:
    #
    # - One record per address point per language. The API emits an address once for each language
    #   in which it has a street name, or, for the few rows with no street name in any language,
    #   each language in which it has a municipality name. A bilingual Brussels address therefore
    #   exists as both a Dutch and a French record, sharing `address_id` but differing in `id`,
    #   `language` and `line_1`. `id` is `fodbosa_` followed by `address_id`, `street_id`,
    #   `municipality_id` and the language code, pipe separated (`fodbosa_1000000|3048|21007|fr`).
    #   The resolve endpoints read the trailing language code to find the record.
    # - Every property is always present. A value the register does not hold is an empty string
    #   `""`, never null. `latitude` and `longitude` are empty strings when the WGS84 pair does not
    #   parse.
    # - `line_1` is the street name and `house_number` joined by a space, with the box number
    #   appended after ` - ` and prefixed `bus` in Dutch and German or `boîte` in French: `rue
    #   Rodenbach 5 - boîte bt08`. Absent parts are dropped with their separator. There are no
    #   further address lines.
    # - `streetname_*` and `municipality_name_*` keep FOD BOSA's casing. `postname_*` is title cased
    #   because the register supplies it in upper case (`GENT` becomes `Gent`). The street name
    #   inside `line_1` is normalised further: double quotes and a trailing parenthetical are
    #   removed, and in French the leading street type is lower cased, so a `streetname_fr` of `Rue
    #   Rodenbach` appears in `line_1` as `rue Rodenbach`.
    # - Only `current` addresses are indexed. The register's `proposed`, `retired` and `rejected`
    #   records, around 7% of the file, are not served.
    # - FOD BOSA re-surveys address points between vintages, so a coordinate can move by a metre or
    #   so between weekly refreshes.
    class FodbosaAddress < Model
      # Globally unique internally generated identifier for an address
      #
      # @return [String]
      def id = @hash["id"]

      # Dataset the address originates from.
      #
      # @return [String]
      def dataset = @hash["dataset"]

      # Full country names (ISO 3166)
      #
      # @return [String]
      def country = @hash["country"]

      # 3 letter country code (ISO 3166-1)
      #
      # @return [String]
      def country_iso = @hash["country_iso"]

      # 2 letter country code (ISO 3166-1)
      #
      # @return [String]
      def country_iso_2 = @hash["country_iso_2"]

      # Language represented by 2 letter ISO Code (639-1)
      #
      # @return [String]
      def language = @hash["language"]

      # House number, duplicated from `house_number` for consistency with other datasets. It does
      # not identify the address on its own: boxes on the same number differ only by `box_number`.
      #
      # @return [String]
      def address = @hash["address"]

      # First address line. Street name, house number and, where present, box number, rendered in
      # the address language.
      #
      # @return [String]
      def line_1 = @hash["line_1"]

      # The latitude of the address or postcode (WGS84).
      #
      # @return [String, Float]
      def latitude = @hash["latitude"]

      # The longitude of the address or postcode (WGS84).
      #
      # @return [String, Float]
      def longitude = @hash["longitude"]

      # X coordinate of the address in the BD72 / Belgian Lambert 72 (EPSG:31370) coordinate system.
      #
      # @return [String]
      def epsg_31370_x = @hash["epsg_31370_x"]

      # Y coordinate of the address in the BD72 / Belgian Lambert 72 (EPSG:31370) coordinate system.
      #
      # @return [String]
      def epsg_31370_y = @hash["epsg_31370_y"]

      # Latitude of the address in the WGS84 (EPSG:4326) coordinate system. String form of
      # `latitude`.
      #
      # @return [String]
      def epsg_4326_lat = @hash["epsg_4326_lat"]

      # Longitude of the address in the WGS84 (EPSG:4326) coordinate system. String form of
      # `longitude`.
      #
      # @return [String]
      def epsg_4326_lon = @hash["epsg_4326_lon"]

      # Address local identifier assigned by the data supplier.
      #
      # @return [String]
      def address_id = @hash["address_id"]

      # Box or apartment number.
      #
      # @return [String]
      def box_number = @hash["box_number"]

      # House number.
      #
      # @return [String]
      def house_number = @hash["house_number"]

      # Municipality local identifier (NIS code) assigned by the data supplier.
      #
      # @return [String]
      def municipality_id = @hash["municipality_id"]

      # Municipality name in German.
      #
      # @return [String]
      def municipality_name_de = @hash["municipality_name_de"]

      # Municipality name in French.
      #
      # @return [String]
      def municipality_name_fr = @hash["municipality_name_fr"]

      # Municipality name in Dutch.
      #
      # @return [String]
      def municipality_name_nl = @hash["municipality_name_nl"]

      # Postal code. 4 digits, first digit non-zero.
      #
      # @return [String]
      def postcode = @hash["postcode"]

      # Post town name in French.
      #
      # @return [String]
      def postname_fr = @hash["postname_fr"]

      # Post town name in Dutch.
      #
      # @return [String]
      def postname_nl = @hash["postname_nl"]

      # Street local identifier assigned by the data supplier.
      #
      # @return [String]
      def street_id = @hash["street_id"]

      # Street name in German.
      #
      # @return [String]
      def streetname_de = @hash["streetname_de"]

      # Street name in French.
      #
      # @return [String]
      def streetname_fr = @hash["streetname_fr"]

      # Street name in Dutch.
      #
      # @return [String]
      def streetname_nl = @hash["streetname_nl"]

      # ISO 3166-2 code of the region in which the address is located. One of `BE-BRU` (Brussels
      # Capital Region), `BE-VLG` (Flanders) or `BE-WAL` (Wallonia).
      #
      # @return [String]
      def region_code = @hash["region_code"]

      # Address lifecycle status assigned by the data supplier. Only `current` addresses are indexed
      # and served, so this is always `current`. The supplier's remaining codes (`proposed`,
      # `reserved`, `retired`, `rejected`) are filtered out.
      #
      # @return [String]
      def status = @hash["status"]
    end
  end
end
