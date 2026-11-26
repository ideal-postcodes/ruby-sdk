# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # Switzerland and Liechtenstein Address
    #
    # An address in the Swisstopo dataset, which covers Switzerland and Liechtenstein.
    #
    # Fields are grouped by the upstream Swisstopo product they come from: the building address
    # directory (`gebaeudeadressverzeichnis`), the street directory (`strassenverzeichnis`) and the
    # official directory of towns and cities (`amtovz`).
    #
    # Records marked as multilingual upstream are split into one address per street name, so
    # `language` identifies the language of the street name.
    class SwtAddress < Model
      # Globally unique internally generated identifier for an address
      #
      # @return [String]
      def id = @hash["id"]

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

      # Canton name, in the language of the address (e.g. `"Basel-Stadt"`, `"Grigioni"`,
      # `"Grischun"`). For Liechtenstein addresses this is the district.
      #
      # @return [String]
      def canton = @hash["canton"]

      # House number. Same value as `adr_number`.
      #
      # @return [String]
      def address = @hash["address"]

      # First address line. The building name where present, otherwise the street name and house
      # number.
      #
      # @return [String]
      def line_1 = @hash["line_1"]

      # Second address line. The street name and house number where `line_1` holds a building name.
      #
      # @return [String]
      def line_2 = @hash["line_2"]

      # The latitude of the address or postcode (WGS84).
      #
      # @return [String, Float]
      def latitude = @hash["latitude"]

      # The longitude of the address or postcode (WGS84).
      #
      # @return [String, Float]
      def longitude = @hash["longitude"]

      # Federal building address identifier (Eidgenössischer Gebäudeadressidentifikator).
      #
      # @return [Integer]
      def adr_egaid = @hash["adr_egaid"]

      # Federal street identifier (Eidgenössischer Strassenidentifikator). Joins the address to the
      # street directory.
      #
      # @return [Integer]
      def str_esid = @hash["str_esid"]

      # Federal building identifier (Eidgenössischer Gebäudeidentifikator).
      #
      # @return [Integer]
      def bdg_egid = @hash["bdg_egid"]

      # Entrance identifier within the building.
      #
      # @return [Integer]
      def adr_edid = @hash["adr_edid"]

      # Street name label. For French and Italian addresses the leading street type is lowercased
      # (e.g. `"rue de la Gare"`).
      #
      # @return [String]
      def stn_label = @hash["stn_label"]

      # House/address number (e.g. `"12"`, `"12A"`).
      #
      # @return [String]
      def adr_number = @hash["adr_number"]

      # Building category from the Federal Building and Dwelling Register (GWR), e.g.
      # `"residential"`, `"non_residential"`.
      #
      # @return [String]
      def bdg_category = @hash["bdg_category"]

      # Building name.
      #
      # @return [String]
      def bdg_name = @hash["bdg_name"]

      # Postal code and locality label (e.g. `"8001 Zürich"`).
      #
      # @return [String]
      def zip_label = @hash["zip_label"]

      # Federal municipality number assigned by the Federal Statistical Office (FSO/BFS).
      #
      # @return [Integer]
      def com_fosnr = @hash["com_fosnr"]

      # Municipality name.
      #
      # @return [String]
      def com_name = @hash["com_name"]

      # Canton abbreviation (e.g. `"ZH"`, `"BE"`).
      #
      # @return [String]
      def com_canton = @hash["com_canton"]

      # Address status from the GWR, e.g. `"real"`, `"projected"`.
      #
      # @return [String]
      def adr_status = @hash["adr_status"]

      # Whether the address is an official address.
      #
      # @return [Boolean]
      def adr_official = @hash["adr_official"]

      # Date the address record was last modified, formatted `DD.MM.YYYY`.
      #
      # @return [String]
      def adr_modified = @hash["adr_modified"]

      # Easting coordinate of the address in the Swiss coordinate system CH1903+/LV95 (EPSG:2056),
      # in metres.
      #
      # @return [String]
      def adr_easting = @hash["adr_easting"]

      # Northing coordinate of the address in the Swiss coordinate system CH1903+/LV95 (EPSG:2056),
      # in metres.
      #
      # @return [String]
      def adr_northing = @hash["adr_northing"]

      # Street type, e.g. `"Street"`, `"Area"`.
      #
      # @return [String]
      def str_type = @hash["str_type"]

      # Street status, e.g. `"real"`, `"projected"`.
      #
      # @return [String]
      def str_status = @hash["str_status"]

      # Whether the street name is official.
      #
      # @return [Boolean]
      def str_official = @hash["str_official"]

      # Date the street record was last modified, formatted `DD.MM.YYYY`.
      #
      # @return [String]
      def str_modified = @hash["str_modified"]

      # Easting coordinate of the street centroid in the Swiss coordinate system CH1903+/LV95
      # (EPSG:2056), in metres.
      #
      # @return [String]
      def str_easting = @hash["str_easting"]

      # Northing coordinate of the street centroid in the Swiss coordinate system CH1903+/LV95
      # (EPSG:2056), in metres.
      #
      # @return [String]
      def str_northing = @hash["str_northing"]

      # Locality name from the Official Directory of Towns and Cities (Amtliches
      # Ortschaftenverzeichnis).
      #
      # @return [String]
      def ortschaftsname = @hash["ortschaftsname"]

      # 4-digit Swiss postal code, zero padded.
      #
      # @return [String]
      def plz4 = @hash["plz4"]

      # 2-digit supplementary code distinguishing localities that share a 4-digit postal code.
      #
      # @return [String, nil]
      def zusatzziffer = @hash["zusatzziffer"]

      # Unique identifier for the postal code record.
      #
      # @return [Integer, nil]
      def zip_id = @hash["zip_id"]

      # Municipality name (Gemeindename) from the locality directory.
      #
      # @return [String, nil]
      def gemeindename = @hash["gemeindename"]

      # Federal municipality number assigned by the Federal Statistical Office (BFS-Nr).
      #
      # @return [Integer, nil]
      def bfs_nr = @hash["bfs_nr"]

      # Canton abbreviation from the locality directory (e.g. `"ZH"`, `"GE"`).
      #
      # @return [String]
      def kantonskürzel = @hash["kantonskürzel"]

      # Language of the address, mirroring `language`.
      #
      # @return [String, nil]
      def sprache = @hash["sprache"]

      # Date the postal code record became valid, formatted `YYYY-MM-DD`.
      #
      # @return [String, nil]
      def validity = @hash["validity"]
    end
  end
end
