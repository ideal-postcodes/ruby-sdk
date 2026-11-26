# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # Canada NAR Address
    #
    # A Canadian civic address from the National Address Register (NAR), published by Statistics
    # Canada under the Statistics Canada Open Licence. Each address carries its civic number,
    # street, municipality, province and postal code, a point coordinate, and its census
    # subdivision, federal electoral district and economic region, in English and French. Statistics
    # Canada publishes around 17.2 million addresses and refreshes them annually. 99.5% carry a full
    # postal code and 95.7% carry a latitude and longitude.
    #
    # Conventions:
    #
    # - One record per address. `id` is `cannar_` followed by `addr_guid`, a pipe and the language
    #   code (`cannar_<addr_guid>|en`). The suffix selects the English or French form of the record,
    #   so preserve it verbatim when resolving an address.
    # - `language` is `en` or `fr`. The API derives it rather than reading it from the file: a
    #   French street type gives `fr`, and the types both languages share (`AV`, `PROM`, `ROUTE`,
    #   `RTE`) give `fr` in Quebec and New Brunswick and `en` elsewhere. An address appears under
    #   one language only. There is no paired English and French copy of the same record. The
    #   `csd_*`, `fed_*` and `er_*` name pairs are returned in both languages whatever the record's
    #   `language`.
    # - `line_1` is the number and street. A hyphen joins the apartment or suite number to the civic
    #   number (`306-1 Finch Bay`). A letter civic number suffix joins without a space (`5A`), a
    #   numeric one with a space (`1 1/2`). The street comes from the `mail_street_*` fields where
    #   `mail_street_name` is present and from the `official_street_*` fields otherwise. In English
    #   the street type follows the name (`Iron Horse Dr`), except `Route`, which precedes it. In
    #   French the type is lower cased and precedes the name (`rue d'Andermatt`).
    # - `line_2` carries the PO Box or Rural Route line from `bu_n_civic_add` (`PO Box 377`, `RR
    #   4`). There is no third line. `address` is the number component of `line_1` on its own,
    #   apartment included (`5A`, `306-1`).
    # - The API title cases `mail_street_name`, `mail_street_type`, `mail_mun_name` and
    #   `official_street_type`. Every other text field is as Statistics Canada ships it, so
    #   `mail_prov_abvn`, `mail_postal_code`, `mail_street_dir` and `official_street_dir` stay upper
    #   case and the `csd_*`, `fed_*` and `er_*` names keep their supplied case.
    # - No field is null. A value absent upstream is an empty string `""`, including `latitude` and
    #   `longitude` where the location has no coordinate.
    # - `latitude` and `longitude` repeat `reppoint_latitude` and `reppoint_longitude`: the WGS84
    #   representative point of the location record, shared by every address at the same `loc_guid`.
    #   `bg_x` and `bg_y` are the building's coordinates in EPSG:3347, returned as strings.
    class CannarAddress < Model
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

      # House number, prefixed with the apartment or suite number and a hyphen where one is present.
      # E.g. `1425` or `10-123 1/2`.
      #
      # @return [String]
      def address = @hash["address"]

      # First address line. House number and street.
      #
      # @return [String]
      def line_1 = @hash["line_1"]

      # Second address line. Carries the PO Box or Rural Route delivery information where present.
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

      # Globally unique identifier for location.
      #
      # @return [String]
      def loc_guid = @hash["loc_guid"]

      # Globally unique identifier for address.
      #
      # @return [String]
      def addr_guid = @hash["addr_guid"]

      # Apartment or suite number.
      #
      # @return [String]
      def apt_no_label = @hash["apt_no_label"]

      # The building number assigned to the address.
      #
      # @return [String]
      def civic_no = @hash["civic_no"]

      # A suffix attached to the civic number. E.g. `A` or `1/2`.
      #
      # @return [String]
      def civic_no_suffix = @hash["civic_no_suffix"]

      # Official street name.
      #
      # @return [String]
      def official_street_name = @hash["official_street_name"]

      # Official street designator. E.g. `St`, `Ave`.
      #
      # @return [String]
      def official_street_type = @hash["official_street_type"]

      # Official street direction. E.g. `N`, `SE`.
      #
      # @return [String]
      def official_street_dir = @hash["official_street_dir"]

      # Province code. E.g. `59` for British Columbia.
      #
      # @return [String]
      def prov_code = @hash["prov_code"]

      # Census subdivision English name.
      #
      # @return [String]
      def csd_eng_name = @hash["csd_eng_name"]

      # Census subdivision French name.
      #
      # @return [String]
      def csd_fre_name = @hash["csd_fre_name"]

      # English code indicating the type of Census Subdivision.
      #
      # @return [String]
      def csd_type_eng_code = @hash["csd_type_eng_code"]

      # French code indicating the type of Census Subdivision.
      #
      # @return [String]
      def csd_type_fre_code = @hash["csd_type_fre_code"]

      # Name of the street used in the mailing address.
      #
      # @return [String]
      def mail_street_name = @hash["mail_street_name"]

      # Designator of the street used in the mailing address.
      #
      # @return [String]
      def mail_street_type = @hash["mail_street_type"]

      # Direction of the street used in the mailing address.
      #
      # @return [String]
      def mail_street_dir = @hash["mail_street_dir"]

      # Municipality name used in the mailing address.
      #
      # @return [String]
      def mail_mun_name = @hash["mail_mun_name"]

      # Province abbreviation used in the mailing address.
      #
      # @return [String]
      def mail_prov_abvn = @hash["mail_prov_abvn"]

      # Postal code used in the mailing address. Returned as supplied by the provider, without a
      # space between the forward sortation area and local delivery unit.
      #
      # @return [String]
      def mail_postal_code = @hash["mail_postal_code"]

      # Legal Subdivision number within the Dominion Land Survey system for the address location.
      #
      # @return [String]
      def bg_dls_lsd = @hash["bg_dls_lsd"]

      # Quarter section within a section of the Dominion Land Survey system for the address
      # location.
      #
      # @return [String]
      def bg_dls_qtr = @hash["bg_dls_qtr"]

      # Section number within a township of the Dominion Land Survey system for the address
      # location.
      #
      # @return [String]
      def bg_dls_sctn = @hash["bg_dls_sctn"]

      # Township number within the Dominion Land Survey system for the address location.
      #
      # @return [String]
      def bg_dls_twnshp = @hash["bg_dls_twnshp"]

      # Range number within a meridian of the Dominion Land Survey system for the address location.
      #
      # @return [String]
      def bg_dls_rng = @hash["bg_dls_rng"]

      # Meridian number within the Dominion Land Survey system for the address location.
      #
      # @return [String]
      def bg_dls_mrd = @hash["bg_dls_mrd"]

      # X coordinate of the building in the EPSG:3347 projected grid, in metres, returned as a
      # string.
      #
      # @return [String]
      def bg_x = @hash["bg_x"]

      # Y coordinate of the building in the EPSG:3347 projected grid, in metres, returned as a
      # string.
      #
      # @return [String]
      def bg_y = @hash["bg_y"]

      # Additional delivery information for the mailing address, such as a PO Box or Rural Route.
      # Upper cased, with the first `BOX` token recased to `Box` (`PO Box 377`).
      #
      # @return [String]
      def bu_n_civic_add = @hash["bu_n_civic_add"]

      # Building usage code.
      #
      # @return [String]
      def bu_use = @hash["bu_use"]

      # Unique identifier code for a Census Subdivision (CSD).
      #
      # @return [String]
      def csd_code = @hash["csd_code"]

      # Unique identifier code for a federal electoral district.
      #
      # @return [String]
      def fed_code = @hash["fed_code"]

      # Name of the federal electoral district in English.
      #
      # @return [String]
      def fed_eng_name = @hash["fed_eng_name"]

      # Name of the federal electoral district in French.
      #
      # @return [String]
      def fed_fre_name = @hash["fed_fre_name"]

      # Unique identifier code for an economic region.
      #
      # @return [String]
      def er_code = @hash["er_code"]

      # Name of the economic region in English.
      #
      # @return [String]
      def er_eng_name = @hash["er_eng_name"]

      # Name of the economic region in French.
      #
      # @return [String]
      def er_fre_name = @hash["er_fre_name"]

      # The latitude of the address or postcode (WGS84).
      #
      # @return [String, Float]
      def reppoint_latitude = @hash["reppoint_latitude"]

      # The longitude of the address or postcode (WGS84).
      #
      # @return [String, Float]
      def reppoint_longitude = @hash["reppoint_longitude"]
    end
  end
end
