# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # Austria BEV Address
    #
    # An address from the Adressregister, Austria's official address register published by the
    # Bundesamt für Eich- und Vermessungswesen (BEV) under Open Government Data Austria.
    #
    # One record per building at an address: the address (`adrcd`) is joined to its building
    # (`subcd`, `objektnummer`), municipality, locality, street and census district lookups.
    #
    # Field names follow the German source. House numbers are decomposed into up to four
    # number/letter/connector parts (`hausnrzahl1`-`hausnrzahl4`) and supplied pre-combined
    # (`hnr_adr_zusammen`, `hnr_geb_zusammen`, `address`). Values sourced from list columns (`kgnr`,
    # `objfunktkennziffer`) are returned comma-separated.
    class BevAddress < Model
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

      # Complete house number: `hnr_adr_zusammen` combined with `hnr_geb_zusammen`.
      #
      # @return [String]
      def address = @hash["address"]

      # First address line. The building or farmstead name (`hofname`) where one is present,
      # otherwise the street line (street name plus `address`).
      #
      # @return [String]
      def line_1 = @hash["line_1"]

      # Second address line. The street line (street name plus `address`) where `line_1` holds the
      # building name.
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

      # Unique identifier of the address
      #
      # @return [String]
      def adrcd = @hash["adrcd"]

      # Comma-separated cadastral numbers (Katastralgemeindenummer) of the land parcels associated
      # with the address
      #
      # @return [String]
      def kgnr = @hash["kgnr"]

      # Municipality unique identifier
      #
      # @return [String]
      def gkz = @hash["gkz"]

      # Locality unique identifier
      #
      # @return [String]
      def okz = @hash["okz"]

      # Postal code
      #
      # @return [String]
      def plz = @hash["plz"]

      # Street unique identifier
      #
      # @return [String]
      def skz = @hash["skz"]

      # Census district unique identifier
      #
      # @return [String]
      def zaehlsprengel = @hash["zaehlsprengel"]

      # Text before house number
      #
      # @return [String]
      def hausnrtext = @hash["hausnrtext"]

      # House number part 1
      #
      # @return [Integer]
      def hausnrzahl1 = @hash["hausnrzahl1"]

      # House letter part 1
      #
      # @return [String]
      def hausnrbuchstabe1 = @hash["hausnrbuchstabe1"]

      # House number connector 1. `-` indicates `hausnrzahl1` to `hausnrzahl2` is a range.
      #
      # @return [String]
      def hausnrverbindung1 = @hash["hausnrverbindung1"]

      # @return [String, Integer]
      def hausnrzahl2 = @hash["hausnrzahl2"]

      # House letter part 2
      #
      # @return [String]
      def hausnrbuchstabe2 = @hash["hausnrbuchstabe2"]

      # House number range scheme (even, odd, all or not specified), as German source text
      #
      # @return [String]
      def hausnrbereich = @hash["hausnrbereich"]

      # Complete house number of the address (combination of house number parts and letters)
      #
      # @return [String]
      def hnr_adr_zusammen = @hash["hnr_adr_zusammen"]

      # Parcel number used as an address when no house number is present. `0` where unused.
      #
      # @return [Integer]
      def gnradresse = @hash["gnradresse"]

      # Name of building or building complex (e.g. farmstead), title cased
      #
      # @return [String]
      def hofname = @hash["hofname"]

      # Easting / X coordinate in the coordinate reference system given by `epsg`
      #
      # @return [String]
      def rw = @hash["rw"]

      # Northing / Y coordinate in the coordinate reference system given by `epsg`
      #
      # @return [String]
      def hw = @hash["hw"]

      # Coordinate reference system identifier for `rw` and `hw`
      #
      # @return [Integer]
      def epsg = @hash["epsg"]

      # Coordinate accuracy level (building level, parcel level, etc.)
      #
      # @return [String]
      def quelladresse = @hash["quelladresse"]

      # Coordinate determination method (DKM, surveying office, municipality, etc.)
      #
      # @return [String]
      def bestimmungsart = @hash["bestimmungsart"]

      # Subcode to distinguish multiple buildings at the same address
      #
      # @return [String]
      def subcd = @hash["subcd"]

      # Object number of the building
      #
      # @return [String]
      def objektnummer = @hash["objektnummer"]

      # Comma-separated building function codes for the building (e.g. `01` pharmacy, `04` fire
      # department, `08` school, `99` no function assigned)
      #
      # @return [String]
      def objfunktkennziffer = @hash["objfunktkennziffer"]

      # `1` where this is the primary address for the associated building, `0` otherwise
      #
      # @return [Integer]
      def hauptadresse = @hash["hauptadresse"]

      # House number connector 2
      #
      # @return [String]
      def hausnrverbindung2 = @hash["hausnrverbindung2"]

      # @return [String, Integer]
      def hausnrzahl3 = @hash["hausnrzahl3"]

      # House letter part 3
      #
      # @return [String]
      def hausnrbuchstabe3 = @hash["hausnrbuchstabe3"]

      # House number connector 3
      #
      # @return [String]
      def hausnrverbindung3 = @hash["hausnrverbindung3"]

      # @return [String, Integer]
      def hausnrzahl4 = @hash["hausnrzahl4"]

      # House letter part 4
      #
      # @return [String]
      def hausnrbuchstabe4 = @hash["hausnrbuchstabe4"]

      # Building description
      #
      # @return [String]
      def hausnrgebaeudebez = @hash["hausnrgebaeudebez"]

      # Complete building designation (combination of house number and building designation)
      #
      # @return [String]
      def hnr_geb_zusammen = @hash["hnr_geb_zusammen"]

      # Code indicating the primary use or function of the building (e.g. `01` one apartment, `02`
      # two or more apartments, `05` office building)
      #
      # @return [String]
      def eigenschaft = @hash["eigenschaft"]

      # Name of the municipality
      #
      # @return [String]
      def gemeindename = @hash["gemeindename"]

      # Name of the locality
      #
      # @return [String]
      def ortsname = @hash["ortsname"]

      # Name of the street
      #
      # @return [String]
      def strassenname = @hash["strassenname"]

      # Street type (e.g. "Allee", "Strasse")
      #
      # @return [String]
      def strassennamenzusatz = @hash["strassennamenzusatz"]

      # Indicates whether the street type is included in the street name
      #
      # @return [Integer]
      def szusadrbest = @hash["szusadrbest"]

      # Postal town name
      #
      # @return [String]
      def zustellort = @hash["zustellort"]

      # Postal town identifier
      #
      # @return [String]
      def zustellort_id = @hash["zustellort_id"]

      # Name of the census district
      #
      # @return [String]
      def zaehlsprengelname = @hash["zaehlsprengelname"]
    end
  end
end
