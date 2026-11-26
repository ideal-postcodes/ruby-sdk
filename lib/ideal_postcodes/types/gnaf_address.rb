# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # Australia G-NAF Address
    #
    # An Australian address from the Geocoded National Address File (G-NAF), published by Geoscape.
    # Covers Australia and the external territories of Cocos (Keeling) Islands, Christmas Island and
    # Norfolk Island.
    #
    # Every attribute is always present. The API returns fields with no value as an empty string
    # `""`.
    #
    # The API returns attributes sourced from a one-to-many table (address aliases, site geocodes,
    # locality aliases, street locality aliases) as a single comma separated string, with one
    # element per related record. Related lists share an ordering, so the nth element of each
    # describes the same record.
    class GnafAddress < Model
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

      # First address line. The building name where one is recorded, otherwise the street line.
      #
      # @return [String]
      def line_1 = @hash["line_1"]

      # Second address line. The street line where `line_1` carries a building name.
      #
      # @return [String]
      def line_2 = @hash["line_2"]

      # Language represented by 2 letter ISO Code (639-1)
      #
      # @return [String]
      def language = @hash["language"]

      # Address / House Number uniquely identifying the address along the specified street. For a
      # ranged address this is the number matched from the query, not the whole range.
      #
      # @return [String]
      def address = @hash["address"]

      # The latitude of the address or postcode (WGS84).
      #
      # @return [String, Float]
      def latitude = @hash["latitude"]

      # The longitude of the address or postcode (WGS84).
      #
      # @return [String, Float]
      def longitude = @hash["longitude"]

      # The Persistent Identifier is unique to the real world feature this record represents.
      #
      # @return [String]
      def address_detail_pid = @hash["address_detail_pid"]

      # ISO 8601 date-time this record was created.
      #
      # @return [String]
      def date_created = @hash["date_created"]

      # ISO 8601 date-time this record was last modified (not retired/recreated in line with ICSM
      # standard).
      #
      # @return [String]
      def date_last_modified = @hash["date_last_modified"]

      # ISO 8601 date-time this record was retired.
      #
      # @return [String]
      def date_retired = @hash["date_retired"]

      # Combines both building/property name fields. Field length: up to 200 alphanumeric characters
      # (AS4590:2006 5.7).
      #
      # @return [String]
      def building_name = @hash["building_name"]

      # Lot number prefix. Field length: up to two alphanumeric characters (AS4590:2006 5.8.1).
      #
      # @return [String]
      def lot_number_prefix = @hash["lot_number_prefix"]

      # Lot number. Field length: up to five alphanumeric characters (AS4590:2006 5.8.1).
      #
      # @return [String]
      def lot_number = @hash["lot_number"]

      # Lot number suffix. Field length: up to two alphanumeric characters (AS4590:2006 5.8.1).
      #
      # @return [String]
      def lot_number_suffix = @hash["lot_number_suffix"]

      # Specification of the type of a separately identifiable portion within a building/complex.
      # Field Length: up to seven upper case alpha characters (AS4590:2006 5.5.1.1).
      #
      # @return [String]
      def flat_type_code = @hash["flat_type_code"]

      # Flat/unit number prefix. Field length: up to two alphanumeric characters (AS4590:2006
      # 5.5.1.2).
      #
      # @return [String]
      def flat_number_prefix = @hash["flat_number_prefix"]

      # @return [String, Integer]
      def flat_number = @hash["flat_number"]

      # Flat/unit number suffix. Field length: up to two alphanumeric characters (AS4590:2006
      # 5.5.1.2).
      #
      # @return [String]
      def flat_number_suffix = @hash["flat_number_suffix"]

      # Level type. Field length: up to four alphanumeric characters (AS4590:2006 5.5.2.1).
      #
      # @return [String]
      def level_type_code = @hash["level_type_code"]

      # Level number prefix. Field length: up to two alphanumeric characters (AS4590:2006 5.5.2.2).
      #
      # @return [String]
      def level_number_prefix = @hash["level_number_prefix"]

      # @return [String, Integer]
      def level_number = @hash["level_number"]

      # Level number suffix. Field length: up to two alphanumeric characters (AS4590:2006 5.5.2.2).
      #
      # @return [String]
      def level_number_suffix = @hash["level_number_suffix"]

      # Prefix for the first (or only) number in range. Field length: up to three uppercase
      # alphanumeric characters (AS4590:2006 5.5.3.1).
      #
      # @return [String]
      def number_first_prefix = @hash["number_first_prefix"]

      # @return [String, Integer]
      def number_first = @hash["number_first"]

      # Suffix for the first (or only) number in range. Field length: up to two uppercase
      # alphanumeric characters (AS4590:2006 5.5.3.1).
      #
      # @return [String]
      def number_first_suffix = @hash["number_first_suffix"]

      # Prefix for the last number in range. Field length: up to three uppercase alphanumeric
      # characters (AS4590:2006 5.5.3.2).
      #
      # @return [String]
      def number_last_prefix = @hash["number_last_prefix"]

      # @return [String, Integer]
      def number_last = @hash["number_last"]

      # Suffix for the last number in range. Field length: up to two uppercase alphanumeric
      # characters (AS4590:2006 5.5.3.2).
      #
      # @return [String]
      def number_last_suffix = @hash["number_last_suffix"]

      # Identifier of the street locality this address sits on. Not mandatory - some G-NAF records
      # do not require a street (e.g. a remote rural property).
      #
      # @return [String]
      def street_locality_pid = @hash["street_locality_pid"]

      # A = Alias record, P = Principal record.
      #
      # @return [String]
      def alias_principal = @hash["alias_principal"]

      # Postcodes are optional as prescribed by AS4819 and AS4590:2006 5.13.
      #
      # @return [String]
      def postcode = @hash["postcode"]

      # Private street information. This is not broken up into name/type/suffix. Field length: up to
      # 75 alphanumeric characters. This is not currently populated.
      #
      # @return [String]
      def private_street = @hash["private_street"]

      # Generic parcel id field derived from the Geoscape Australia's Cadastre parcel where
      # available.
      #
      # @return [String]
      def legal_parcel_id = @hash["legal_parcel_id"]

      # @return [String, Integer]
      def confidence = @hash["confidence"]

      # Binary indicator of the level of geocoding this address has. e.g. 0 = 000 = (No geocode), 1
      # = 001 = (No Locality geocode, No Street geocode, Address geocode), etc.
      #
      # @return [Integer]
      def level_geocoded_code = @hash["level_geocoded_code"]

      # Indicator that identifies if the address is P (Primary) or S (secondary).
      #
      # @return [String]
      def primary_secondary = @hash["primary_secondary"]

      # Comma separated alias types for this address (e.g. "Synonym"), one per alias record.
      #
      # @return [String]
      def alias_type_code = @hash["alias_type_code"]

      # Unique abbreviation for the geocode type of the default geocode.
      #
      # @return [String]
      def geocode_type_code = @hash["geocode_type_code"]

      # @return [String, Float]
      def default_latitude = @hash["default_latitude"]

      # @return [String, Float]
      def default_longitude = @hash["default_longitude"]

      # The code indicating the type of change, for example, LOC-STN for locality name and street
      # name change.
      #
      # @return [String]
      def address_change_type_code = @hash["address_change_type_code"]

      # Code for the 2016 mesh block match e.g. 1.
      #
      # @return [String]
      def mb_2016_match_code = @hash["mb_2016_match_code"]

      # Code for the 2021 mesh block match e.g. 1.
      #
      # @return [String]
      def mb_2021_match_code = @hash["mb_2021_match_code"]

      # Address type (e.g. "Postal", "Physical").
      #
      # @return [String]
      def address_type = @hash["address_type"]

      # Address site name. Field length: 200 alphanumeric characters.
      #
      # @return [String]
      def address_site_name = @hash["address_site_name"]

      # Comma separated identifiers relating to each geocoded site (e.g. "Transformer 75658"), one
      # per site geocode record.
      #
      # @return [String]
      def geocode_site_name = @hash["geocode_site_name"]

      # Comma separated abbreviations for each site geocode feature (e.g. "PRCL") (SAWG 7.4.1), one
      # per site geocode record.
      #
      # @return [String]
      def site_geocode_type_code = @hash["site_geocode_type_code"]

      # Comma separated spatial precision of each site geocode, expressed as a number in the range 1
      # (unique identification of feature) to 6 (feature associated to region i.e. postcode).
      #
      # @return [String]
      def reliability_code = @hash["reliability_code"]

      # Comma separated measurements (metres) of each site geocode from other geocodes associated
      # with the same address persistent identifier.
      #
      # @return [String]
      def site_boundary_extent = @hash["site_boundary_extent"]

      # Comma separated planimetric accuracy of each site geocode.
      #
      # @return [String]
      def site_planimetric_accuracy = @hash["site_planimetric_accuracy"]

      # Comma separated elevation of each site geocode. This field is not currently populated.
      #
      # @return [String]
      def elevation = @hash["elevation"]

      # Comma separated longitude of each site geocode (GDA2020).
      #
      # @return [String]
      def site_longitude = @hash["site_longitude"]

      # Comma separated latitude of each site geocode (GDA2020).
      #
      # @return [String]
      def site_latitude = @hash["site_latitude"]

      # @return [String, Integer]
      def geocode_type_priority_order = @hash["geocode_type_priority_order"]

      # Comma separated priority order of each site geocode type, 1 (most precise) to 29 (least
      # precise), one per site geocode record.
      #
      # @return [String]
      def site_geocode_priority_order = @hash["site_geocode_priority_order"]

      # The name of the locality or suburb.
      #
      # @return [String]
      def locality_name = @hash["locality_name"]

      # Required to differentiate localities of the same name within a state.
      #
      # @return [String]
      def primary_postcode = @hash["primary_postcode"]

      # Describes the class of locality (e.g. Gazetted, topographic feature etc.). Lookup to
      # locality class.
      #
      # @return [String]
      def locality_class_code = @hash["locality_class_code"]

      # @return [String, Integer]
      def locality_gnaf_reliability_code = @hash["locality_gnaf_reliability_code"]

      # Comma separated alias names for the locality or suburb.
      #
      # @return [String]
      def locality_alias_name = @hash["locality_alias_name"]

      # Comma separated postcodes, one per locality alias.
      #
      # @return [String]
      def locality_alias_postcode = @hash["locality_alias_postcode"]

      # Comma separated alias type codes, one per locality alias.
      #
      # @return [String]
      def locality_alias_type_code = @hash["locality_alias_type_code"]

      # @return [String, Integer]
      def locality_planimetric_accuracy = @hash["locality_planimetric_accuracy"]

      # @return [String, Float]
      def locality_latitude = @hash["locality_latitude"]

      # @return [String, Float]
      def locality_longitude = @hash["locality_longitude"]

      # The 2016 mesh block code.
      #
      # @return [String]
      def mb_2016_code = @hash["mb_2016_code"]

      # The 2021 mesh block code.
      #
      # @return [String]
      def mb_2021_code = @hash["mb_2021_code"]

      # Comma separated join type codes, one per primary/secondary link on this address. Each is 1
      # OR 2 when the root address:-
      #
      # @return [String]
      def ps_join_type_code = @hash["ps_join_type_code"]

      # The state or territory name, title cased. E.g. Tasmania.
      #
      # @return [String]
      def state_name = @hash["state_name"]

      # The state or territory abbreviation.
      #
      # @return [String]
      def state_abbreviation = @hash["state_abbreviation"]

      # Defines whether this street represents a confirmed or unconfirmed street.
      #
      # @return [String]
      def street_class_code = @hash["street_class_code"]

      # Street name. e.g. "Barney".
      #
      # @return [String]
      def street_name = @hash["street_name"]

      # The street type code. e.g. "Street".
      #
      # @return [String]
      def street_type_code = @hash["street_type_code"]

      # The street suffix code. e.g. "West".
      #
      # @return [String]
      def street_suffix_code = @hash["street_suffix_code"]

      # @return [String, Integer]
      def gnaf_street_confidence = @hash["gnaf_street_confidence"]

      # @return [String, Integer]
      def street_locality_gnaf_reliability_code = @hash["street_locality_gnaf_reliability_code"]

      # Comma separated street alias names. e.g. "Poplar".
      #
      # @return [String]
      def street_locality_alias_street_name = @hash["street_locality_alias_street_name"]

      # Comma separated street type codes, one per street alias. e.g. "Place".
      #
      # @return [String]
      def street_locality_alias_street_type_code = @hash["street_locality_alias_street_type_code"]

      # Comma separated street suffix codes, one per street alias. e.g. "West".
      #
      # @return [String]
      def street_locality_alias_street_suffix_code
        @hash["street_locality_alias_street_suffix_code"]
      end

      # Comma separated alias type codes, one per street alias.
      #
      # @return [String]
      def street_locality_alias_type_code = @hash["street_locality_alias_type_code"]

      # @return [String, Integer]
      def street_locality_boundary_extent = @hash["street_locality_boundary_extent"]

      # @return [String, Integer]
      def street_locality_planimetric_accuracy = @hash["street_locality_planimetric_accuracy"]

      # @return [String, Float]
      def street_locality_latitude = @hash["street_locality_latitude"]

      # @return [String, Float]
      def street_locality_longitude = @hash["street_locality_longitude"]

      # Abbreviation of the street type. e.g. "St".
      #
      # @return [String]
      def street_type_name = @hash["street_type_name"]

      # Comma separated abbreviations of the street type, one per street alias. e.g. "St".
      #
      # @return [String]
      def street_locality_alias_street_type_name = @hash["street_locality_alias_street_type_name"]
    end
  end
end
