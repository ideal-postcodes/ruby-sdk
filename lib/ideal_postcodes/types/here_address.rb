# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # HERE Address
    #
    # An address from HERE Technologies' map data, covering 230 countries and territories across
    # twelve regional datasets named in `dataset`. Each address carries its address lines, house
    # number (`address`), street name, HERE's administrative hierarchy (`order1_name`,
    # `order2_name`, `order8_name`, `builtup_name`), a postal code where the country has one,
    # display and delivery coordinates and, where HERE holds them, the building, unit, level and
    # unit name. Depth varies by country, from building level down to region level only. HERE
    # refreshes the data quarterly.
    #
    # Conventions:
    #
    # - A record is one of four kinds, named after the dataset in `id`: `ap` an address point, `ar`
    #   an address range, `poi` a point of interest, `loc` a locality. Postal Addressing records are
    #   `pap` and `par`.
    # - `id` is the dataset, the kind, HERE's key and the language code. A range id carries a
    #   further segment holding the interpolated house number (`herewe_ar|74024700!27769096|8|de`).
    # - Text fields are empty strings, never null. Coordinates are empty strings when absent.
    # - Only `line_1` and `line_2` are ever populated. `line_1` is the building name line where the
    #   record has one, otherwise the street line. Ranges, points of interest and localities produce
    #   at most one line.
    # - Casing is as HERE ships it. Only the Postal Addressing fields are title cased.
    # - `language` is the ISO 639-1 code for the record. A street named in more than one language
    #   yields one record per language, identical but for the language segment of `id`.
    class HereAddress < Model
      # Globally unique internally generated identifier for an address
      #
      # @return [String]
      def id = @hash["id"]

      # Three character country code based on ISO Standard 3166.
      #
      # @return [String]
      def country_iso = @hash["country_iso"]

      # HERE regional dataset the address was sourced from.
      #
      # @return [String]
      def dataset = @hash["dataset"]

      # ISO 639-1 language code of the record, mapped down from HERE's three-letter code. Taken from
      # the address point, the road for a range, the point of interest or the administrative place
      # for a locality.
      #
      # @return [String]
      def language = @hash["language"]

      # First address line.
      #
      # @return [String]
      def line_1 = @hash["line_1"]

      # Second address line.
      #
      # @return [String]
      def line_2 = @hash["line_2"]

      # Third address line. Always the empty string `""` for HERE records, which produce at most two
      # lines.
      #
      # @return [String]
      def line_3 = @hash["line_3"]

      # Fourth address line. Always the empty string `""` for HERE records, which produce at most
      # two lines.
      #
      # @return [String]
      def line_4 = @hash["line_4"]

      # Fifth address line. Always the empty string `""` for HERE records, which produce at most two
      # lines.
      #
      # @return [String]
      def line_5 = @hash["line_5"]

      # Address / House Number uniquely identifying the address along the specified road link.
      #
      # @return [String]
      def address = @hash["address"]

      # @return [String, Float]
      def delivery_latitude = @hash["delivery_latitude"]

      # @return [String, Float]
      def delivery_longitude = @hash["delivery_longitude"]

      # Name of the Building to which the Point Address is associated.
      #
      # @return [String]
      def building_name = @hash["building_name"]

      # @return [String, Float]
      def latitude = @hash["latitude"]

      # @return [String, Float]
      def longitude = @hash["longitude"]

      # The full spelling of the street name, including Prefix, Base Name, Suffix, Street Type, and
      # Direction on Sign.
      #
      # @return [String]
      def street_name = @hash["street_name"]

      # Full postal code; could be numeric or alphanumeric postal code.
      #
      # @return [String]
      def postal_code = @hash["postal_code"]

      # Identifies the highest administrative level in which a country can be subdivided.
      #
      # @return [String]
      def order1_name = @hash["order1_name"]

      # Identifies an intermediate administrative level of a country and is a sub-division of an
      # Order-1 area. Only countries with a five (or more) level administrative hierarchy have
      # Order-2 administrative levels defined. This feature can be used for destination selection
      # and map display.
      #
      # @return [String]
      def order2_name = @hash["order2_name"]

      # Identifies the lowest level of the country's administrative hierarchy that is present
      # country-wide. (No gaps exist in the coverage.)
      #
      # @return [String]
      def order8_name = @hash["order8_name"]

      # Identifies the lowest administrative level for a country. This level does not cover the
      # entire country, (as opposed to the Order-8 Area level which does cover the entire country).
      # This feature should be used in conjunction with Zone and Order-8 Area for destination
      # selection. The Built-up Area polygon, as published in RDF_CARTO, can also be used for map
      # display.
      #
      # @return [String]
      def builtup_name = @hash["builtup_name"]

      # Name of the point of interest. Populated for point of interest records only.
      #
      # @return [String]
      def poi_name = @hash["poi_name"]

      # Name of the Building associated with a Micro Point Address.
      #
      # @return [String]
      def building_unit_name = @hash["building_unit_name"]

      # Name of floor or level within a building associated with a Micro Point Address.
      #
      # @return [String]
      def level_name = @hash["level_name"]

      # Name of the unit (suite, etc) associated with a Micro Point Address.
      #
      # @return [String]
      def unit_name = @hash["unit_name"]

      # Additional address or building information.
      #
      # @return [String]
      def suppl_address_info = @hash["suppl_address_info"]

      # Name of the group of buildings with which the address is associated.
      #
      # @return [String]
      def building_grp_name = @hash["building_grp_name"]
    end
  end
end
