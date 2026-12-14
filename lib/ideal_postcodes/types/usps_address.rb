# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # USPS Address
    #
    # The USPS ZIP + 4 record backing a `usps` address.
    # Carries the complete USPS field set for the delivery point, including elements the standard
    # address format does not expose.
    class UspsAddress < Model
      # Globally unique internally generated identifier for an address
      #
      # @return [String]
      def id = @hash["id"]

      # Identifies the address as sourced from USPS
      #
      # @return [String]
      def dataset = @hash["dataset"]

      # Full country names (ISO 3166)
      #
      # @return [String]
      def country = @hash["country"]

      # 3-letter country code (ISO 3166-1)
      #
      # @return [String]
      def country_iso = @hash["country_iso"]

      # 2-letter country code (ISO 3166-1)
      #
      # @return [String]
      def country_iso_2 = @hash["country_iso_2"]

      # Language represented by 2-letter ISO Code (639-1)
      #
      # @return [String]
      def language = @hash["language"]

      # A house, rural route, contract box or Post Office Box number. The numeric or alphanumeric
      # component of an address preceding the street name. Often referred to as house number.
      #
      # @return [String]
      def primary_number = @hash["primary_number"]

      # Number of the subunit, apartment, suite etc
      #
      # @return [String]
      def secondary_number = @hash["secondary_number"]

      # 4-digit ZIP add-on code.
      #
      # @return [String]
      def plus_4_code = @hash["plus_4_code"]

      # The primary delivery line (usually the street address) of the address.
      #
      # @return [String]
      def line_1 = @hash["line_1"]

      # Secondary delivery line of the address. Typically populated if the first line is the firm or
      # building name.
      #
      # @return [String]
      def line_2 = @hash["line_2"]

      # Last line of the address comprising city, state, ZIP Code and ZIP+4
      #
      # @return [String]
      def last_line = @hash["last_line"]

      # A 5-digit code that identifies a specific geographic delivery area. ZIP Codes can represent
      # an area within a state, or a single building or company that has a very high mail volume.
      #
      # @return [String]
      def zip_code = @hash["zip_code"]

      # Nine-digit code that identifies a small geographic delivery area that is serviceable by a
      # single carrier; appears in the last line of the address on a mail piece.
      #
      # @return [String]
      def zip_plus_4_code = @hash["zip_plus_4_code"]

      # Field that contains a number that uniquely identifies a record; used to identify the base
      # record to which an add or delete transaction is being directed. The Update Key Number field
      # is used only when applying transactions to the base file; it is not used in address matching
      # and remains fixed for the life of the record. The field is alphanumeric and consists of the
      # database segment code (V1, V2, W1, W2, X1, X2, Y1, Y2, Z1 or Z2) and eight characters
      # containing an alphanumeric value ranging from 00000001 to AAAAAAAA.
      #
      # @return [String]
      def update_key_number = @hash["update_key_number"]

      # An alphabetic value that identifies the type of data in the record. - G = General delivery
      # (5-Digit ZIP, ZIP + 4 and Carrier Route products) - H = High-rise (ZIP + 4 only) - F = Firm
      # (ZIP + 4 only) - S = Street (5-Digit ZIP, ZIP + 4 and Carrier Route products) - P = PO Box
      # (5-Digit ZIP, ZIP + 4 and Carrier Route products) - R = Rural route/contract (5-Digit ZIP,
      # ZIP + 4 and Carrier Route products) - M = Multi-carrier (Carrier Route product only)
      #
      # @return [String]
      def record_type_code = @hash["record_type_code"]

      # A 4-character ID identifying the postal route for the address. The first character indicates
      # the route type. Specifically: - "B" indicates PO Box - "H" indicates highway - "C" indicates
      # city - "G" indicates general - "R" indicates rural
      #
      # @return [String]
      def carrier_route_id = @hash["carrier_route_id"]

      # A geographic direction that precedes the street name.
      #
      # @return [String]
      def street_pre_directional_abbreviation = @hash["street_pre_directional_abbreviation"]

      # The official name of a street as assigned by a local governing authority. The Street Name
      # field contains only the street name and does not include directionals (EAST, WEST, etc.) or
      # suffixes (ST, DR, BLVD, etc.). This element may also contain literals, such as PO BOX,
      # GENERAL DELIVERY, USS, PSC or UNIT.
      #
      # @return [String]
      def street_name = @hash["street_name"]

      # Code that is the standard USPS abbreviation for the trailing designator in a street address.
      #
      # @return [String]
      def street_suffix_abbreviation = @hash["street_suffix_abbreviation"]

      # A geographic direction that follows the street name.
      #
      # @return [String]
      def street_post_directional_abbreviation = @hash["street_post_directional_abbreviation"]

      # The name of a company, building, apartment complex, shopping center or other distinguishing
      # secondary address information. This field is normally used with firm and highrise records
      # but may also contain literals such as “Postmaster” or “United States Postal Service.”
      #
      # @return [String]
      def building_or_firm_name = @hash["building_or_firm_name"]

      # A descriptive code used to identify the type of address secondary range information in the
      # Address Secondary Range field. This code may be useful in address matching, e.g., the
      # secondary address numbers may indicate apartment, suite or trailer numbers.
      #
      # @return [String]
      def address_secondary_abbreviation = @hash["address_secondary_abbreviation"]

      # Code that specifies whether a record is a base (preferred) or alternate record. Base records
      # (represented as "B") can represent a range of addresses or an individual address, such as a
      # firm record, while alternate records (represented as "A") are individual delivery points.
      # Base records are generally preferred over alternate records. Government deliveries will only
      # be listed on alternate records with the appropriate government building indicator (federal,
      # state or city) set.
      #
      # @return [String]
      def base_alternate_code = @hash["base_alternate_code"]

      # The Locatable Address Conversion Service (LACS) indicator describes records that have been
      # converted to the LACS system (a product/system in a different USPS® product line that allows
      # mailers to identify and convert a rural route address to a city-style address). Rural route
      # and some city addresses are being modified to city-style addresses so that emergency
      # services (e.g., ambulances, police) can find these addresses more efficiently. - L = LACS
      # address: The old (usually rural-route) address that has been converted for the LACS system.
      # - Blank = Not applicable
      #
      # @return [String]
      def lacs_status_indicator = @hash["lacs_status_indicator"]

      # An alphabetic value that identifies the type of government agency at the delivery point
      # and/or whether a firm is the only delivery at an address. For this purpose, "address" is
      # defined as the complete delivery line (e.g., complete street address and, if included as
      # part of the firm record, the secondary abbreviation and/or address secondary number). - A =
      # City government building - alternates only - B = Federal government building - alternates
      # only - C = State government building - alternates only - D = Firm only - base and alternates
      # - E = City government building and firm only - alternates only - F = Federal government
      # building and firm only - alternates only - G = State government building and firm only -
      # alternates only
      #
      # @return [String]
      def government_building_indicator = @hash["government_building_indicator"]

      # A 2-character abbreviation for the name of a state, U.S. territory or armed forces ZIP Code
      # designation. If APO/FPO/DPO, then the state abbreviation will be “AA,” “AE” or “AP.”
      #
      # @return [String]
      def state_abbreviation = @hash["state_abbreviation"]

      # Full name of a state, U.S. territory or armed forces ZIP Code designation.
      #
      # @return [String]
      def state = @hash["state"]

      # Municipality City State Key. Currently blank.
      #
      # @return [String]
      def municipality_city_state_key = @hash["municipality_city_state_key"]

      # An index to the City State file that provides the urbanization name for this delivery range.
      #
      # @return [String]
      def urbanization_city_state_key = @hash["urbanization_city_state_key"]

      # In the Carrier Route, Five-Digit ZIP Code, Delivery Statistics and ZIP + 4 products, an
      # index to the City State product record that provides the preferred last-line name for this
      # address range. In the City State product, the preferred last line city/state key contains
      # the key value of a City State product record that has the default preferred or alternate
      # preferred last-line key for a given ZIP Code.
      #
      # @return [String]
      def preferred_last_line_city_state_key = @hash["preferred_last_line_city_state_key"]

      # The name of the county or parish in which the 5-digit ZIP Code resides. If APO/FPO/DPO, then
      # the county name will be blank.
      #
      # @return [String]
      def county = @hash["county"]

      # A valid city name for mailing purposes; appears in the last line of an address on a mail
      # piece.
      #
      # @return [String]
      def city = @hash["city"]

      # A standard 13-character abbreviation for a city/state name. This field is only used for
      # names that are greater than 13 characters in length and have a city/state mailing name
      # indicator of "Y." If the field is longer than 13 characters and the city/state mailing name
      # indicator is "N," the field will be blank.
      #
      # @return [String]
      def city_abbreviation = @hash["city_abbreviation"]

      # Field that contains the default preferred or alternate preferred last-line name for a ZIP
      # Code.
      #
      # @return [String]
      def preferred_city = @hash["preferred_city"]

      # The type of locale identified in the city/state name. The facility may be a USPS facility,
      # such as a post office, station or branch, or it may be a non-postal place name. City/state
      # name facility codes include the following: - B = Branch - C = Community post office (CPO) -
      # N = Non-postal community name, former USPS facility or place name - P = Post Office - S =
      # Station - U = Urbanization
      #
      # @return [String]
      def city_state_name_facility_code = @hash["city_state_name_facility_code"]

      # A field that describes the type of ZIP area that a 5-digit ZIP Code serves, e.g., a single
      # educational institution, post office boxes only or a single address that has unusually high
      # mail volume or many different addresses. - M = Military ZIP Code - P = ZIP Code having only
      # Post Office Boxes - U = Unique ZIP Code (ZIP assigned to a single organization) - Blank =
      # Standard ZIP with many addresses assigned to it
      #
      # @return [String]
      def zip_classification_code = @hash["zip_classification_code"]

      # Specifies whether or not the city state name can be used as a last line of address on a mail
      # piece. - "Y = City/state name is a USPS-approved mailing name." - "N = City/state name is
      # not approved for mailing purposes."
      #
      # @return [String]
      def city_state_mailing_name_indicator = @hash["city_state_mailing_name_indicator"]

      # Identifies where automation Carrier Route rates are available and where the commingling of
      # automation and non-automation mail, including Enhanced Carrier Routes and 5-digit presort,
      # on the same pallet or in the same container is allowed.
      #
      # @return [String]
      def carrier_route_rate_sortation = @hash["carrier_route_rate_sortation"]

      # A code assigned to Postal Service facilities (primarily Post Offices) to collect cost and
      # statistical data and compile revenue and expense data. Returned as an integer, so leading
      # zeros are dropped: pad to 6 digits to recover the code. An empty string if not available.
      #
      # @return [String, Integer]
      def finance_number = @hash["finance_number"]

      # A standard value identifying a geographic area within the United States served by a member
      # of the U.S. House of Representatives, returned as an integer, e.g. `12`. An empty string for
      # APO/FPO/DPO addresses and for states with a single at-large member.
      #
      # @return [String, Integer]
      def congressional_district_number = @hash["congressional_district_number"]

      # The 3-digit Federal Information Processing Standard (FIPS) code of the county or parish
      # within its state. In Alaska it identifies a region within the state. Returned as an integer,
      # so leading zeros are dropped: `61` is FIPS code `061`. Pad to 3 digits to recover the code.
      # An empty string for APO/FPO/DPO addresses whose record type is "S", "H" or "F".
      #
      # @return [String, Integer]
      def county_number = @hash["county_number"]
    end
  end
end
