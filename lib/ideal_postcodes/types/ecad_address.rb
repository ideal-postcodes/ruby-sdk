# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # Ireland ECAD Address
    #
    # ECAD is the Eircode Address Database. It carries every ECAF postal address element plus
    # GeoDirectory identifiers, building and organisation attributes, administrative area references
    # and An Post sorting information. English and Irish language versions of each address are
    # indexed separately and distinguished by `language`.
    #
    # Unavailable elements are returned as an empty string, never `null`.
    class EcadAddress < Model
      # Globally unique internally generated identifier for an address
      #
      # @return [String]
      def id = @hash["id"]

      # @return [String]
      def dataset = @hash["dataset"]

      # 3 letter country code (ISO 3166-1)
      #
      # @return [String]
      def country_iso = @hash["country_iso"]

      # 2 letter country code (ISO 3166-1)
      #
      # @return [String]
      def country_iso_2 = @hash["country_iso_2"]

      # Full country names (ISO 3166)
      #
      # @return [String]
      def country = @hash["country"]

      # Language represented by 2 letter ISO Code (639-1)
      #
      # @return [String]
      def language = @hash["language"]

      # Address Line 1
      #
      # @return [String]
      def line_1 = @hash["line_1"]

      # Address Line 2
      #
      # @return [String]
      def line_2 = @hash["line_2"]

      # Address Line 3
      #
      # @return [String]
      def line_3 = @hash["line_3"]

      # Address Line 4
      #
      # @return [String]
      def line_4 = @hash["line_4"]

      # Address Line 5
      #
      # @return [String]
      def line_5 = @hash["line_5"]

      # Address Line 6
      #
      # @return [String]
      def line_6 = @hash["line_6"]

      # Address Line 7
      #
      # @return [String]
      def line_7 = @hash["line_7"]

      # Address Line 8
      #
      # @return [String]
      def line_8 = @hash["line_8"]

      # Address Line 9
      #
      # @return [String]
      def line_9 = @hash["line_9"]

      # The department or division within an organisation, e.g. `Accounts Department`. If the
      # department element exists, then the organisation must also exist.
      #
      # @return [String]
      def department = @hash["department"]

      # Organisation name, e.g. `Oak Tree Limited`.
      #
      # @return [String]
      def organisation = @hash["organisation"]

      # The sub-building refers to an apartment, flat or unit within a building, e.g. `Flat 1`.
      #
      # @return [String]
      def sub_building_name = @hash["sub_building_name"]

      # The name given to the building, e.g. `Rose Cottage`. Prepended by sub building, if any, when
      # the sub building does not appear on a line to itself. The building name is omitted if it is
      # the same as either the Organisation or Building Group.
      #
      # @return [String]
      def building_name = @hash["building_name"]

      # A number associated with the whole building. The building number may have a numeric and an
      # alphanumeric component, which are concatenated e.g. 2A, or alternatively will have a simple
      # building number or a complex building number. The building number always relates to the
      # whole building and not a sub-unit within it. A complex building number may be one of the
      # following: - Dual. Two numbers separated by '/' e.g. 63/64 = 63, 64 - Sequence. An odd or
      # even sequence of numbers with lower and upper bound separated by an underscore '_' e.g.
      # `1_5` = 1,3,5 and `2_6` = 2,4,6 - Range. A range of consecutive numbers with lower and upper
      # bound separated by a dash '-' e.g. `63-66` = 63, 64, 65, 66 The building number never
      # appears on a line by itself and can prepend Building Group, Primary Thoroughfare or Primary
      # Locality.
      #
      # @return [String]
      def building_number = @hash["building_number"]

      # A building group is a collection of buildings with a collective name, located on or near the
      # same thoroughfare, e.g. `Marrian Terrace`.
      #
      # @return [String]
      def building_group = @hash["building_group"]

      # The name of the thoroughfare on which premises are located, e.g. `Griffith Road`. It may
      # appear on a line by itself or be appended to either a sub building or building number.
      #
      # @return [String]
      def primary_thoroughfare = @hash["primary_thoroughfare"]

      # It is never present without a primary thoroughfare. The primary thoroughfare is dependent on
      # the secondary thoroughfare and appears before the secondary thoroughfare in any address.
      #
      # @return [String]
      def secondary_thoroughfare = @hash["secondary_thoroughfare"]

      # First locality elements which can refer to areas, districts, industrial estates, towns, etc.
      #
      # @return [String]
      def primary_locality = @hash["primary_locality"]

      # Never present without a primary locality. The secondary locality has a wider geographic
      # scope than the primary locality.
      #
      # @return [String]
      def secondary_locality = @hash["secondary_locality"]

      # Also known as the Post Town.
      #
      # @return [String]
      def tertiary_locality = @hash["tertiary_locality"]

      # One of the 26 Counties in the Republic of Ireland. These counties are sub-national divisions
      # used for the purposes of administrative, geographical and political demarcation. Post County
      # is the County associated with the Post Town, not the geographic county in which the building
      # is located. The Post County is normally used as part of the Postal Address with some
      # exceptions e.g. Dublin Postal Districts where the Post County is not used and some Post
      # Towns (e.g. Tipperary, Kildare, etc.) that have the same name as the Post County.
      #
      # @return [String]
      def post_county = @hash["post_county"]

      # The seven character Eircode has an A65 F4E2 format. The Eircode is a mandatory address
      # element. The last line of a Postal Address will contain the Eircode, displayed with a space.
      # e.g. `A65 F4E2`.
      #
      # @return [String]
      def eircode = @hash["eircode"]

      # The address reference is the An Post GeoDirectory address reference identifier used by the
      # Universal Service Provider.
      #
      # @return [String]
      def address_reference = @hash["address_reference"]

      # The longitude of the address or postcode (WGS84).
      #
      # @return [String, Float]
      def longitude = @hash["longitude"]

      # The latitude of the address or postcode (WGS84).
      #
      # @return [String, Float]
      def latitude = @hash["latitude"]

      # Unique ECAD identifier for the postal address. Up to 10 digits.
      #
      # @return [String, nil]
      def ecad_id = @hash["ecad_id"]

      # GeoDirectory identifier for the organisation. Empty string if the address has no
      # organisation.
      #
      # @return [String, nil]
      def organisation_id = @hash["organisation_id"]

      # GeoDirectory identifier for the address point.
      #
      # @return [String, nil]
      def address_point_id = @hash["address_point_id"]

      # GeoDirectory identifier for the building.
      #
      # @return [String, nil]
      def building_id = @hash["building_id"]

      # GeoDirectory identifier for the building group. Empty string if the address has no building
      # group.
      #
      # @return [String, nil]
      def building_group_id = @hash["building_group_id"]

      # GeoDirectory identifier for the primary thoroughfare.
      #
      # @return [String, nil]
      def primary_thoroughfare_id = @hash["primary_thoroughfare_id"]

      # GeoDirectory identifier for the secondary thoroughfare. Empty string if the address has no
      # secondary thoroughfare.
      #
      # @return [String, nil]
      def secondary_thoroughfare_id = @hash["secondary_thoroughfare_id"]

      # GeoDirectory identifier for the primary locality. Empty string if the address has no primary
      # locality.
      #
      # @return [String, nil]
      def primary_locality_id = @hash["primary_locality_id"]

      # GeoDirectory identifier for the secondary locality. Empty string if the address has no
      # secondary locality.
      #
      # @return [String, nil]
      def secondary_locality_id = @hash["secondary_locality_id"]

      # The name of the post town associated with the premises for postal delivery purposes.
      # Returned in the language given by `language`, and mirrors `tertiary_locality` for this
      # dataset.
      #
      # @return [String, nil]
      def post_town = @hash["post_town"]

      # GeoDirectory identifier for the post town.
      #
      # @return [String, nil]
      def post_town_id = @hash["post_town_id"]

      # GeoDirectory identifier for the post county. Empty string if the address has no post county.
      #
      # @return [String, nil]
      def post_county_id = @hash["post_county_id"]

      # NUA means "non-unique address".
      #
      # @return [Boolean, nil]
      def nua = @hash["nua"]

      # Gaeltacht refers to a district where the Irish government recognises that the Irish language
      # is the predominant language.
      #
      # @return [Boolean, nil]
      def gaeltacht = @hash["gaeltacht"]

      # Addresses points can assume one of the following values:
      #
      # @return [String, nil]
      def address_type = @hash["address_type"]

      # The building type can assume one of the following values:
      #
      # @return [String, nil]
      def building_address_type = @hash["building_address_type"]

      # The building group type can be:
      #
      # @return [String, nil]
      def building_group_address_type = @hash["building_group_address_type"]

      # The locality type can be: - Rural Locality. This is generally a townland. - Industrial
      # Estate. Industrial Estate, Industrial Park, Business Campus, etc. - Shopping District.
      # Shopping Centre. - Housing Estate. Residential Housing Estate. - Village. Based on Census
      # 2011 population < 1,500. - Town. Based on Census 2011 population > 1,500. - Urban Area.
      # Wholly within a village/town/city e.g. Rathmines. - Suburban Locality. This is an area that
      # is both rural and urban, as it is both a townland, and also an area name applied to houses
      # in a town, as the town has extended partially into the townland.
      #
      # @return [String, nil]
      def primary_locality_address_type = @hash["primary_locality_address_type"]

      # The locality type can be: - Rural Locality. This is generally a townland. - Industrial
      # Estate. Industrial Estate, Industrial Park, Business Campus, etc. - Shopping District.
      # Shopping Centre. - Housing Estate. Residential Housing Estate. - Village. Based on Census
      # 2011 population < 1,500. - Town. Based on Census 2011 population > 1,500. - Urban Area.
      # Wholly within a village/town/city e.g. Rathmines. - Suburban Locality. This is an area that
      # is both rural and urban, as it is both a townland, and also an area name applied to houses
      # in a town, as the town has extended partially into the townland.
      #
      # @return [String, nil]
      def secondary_locality_address_type = @hash["secondary_locality_address_type"]

      # Describes the type of building, e.g. detached, semi-detached, bungalow.
      #
      # @return [String, nil]
      def building_type = @hash["building_type"]

      # A Yes/No field, indicating whether or not the building is a holiday home. Empty string if
      # unknown.
      #
      # @return [String, nil]
      def holiday_home = @hash["holiday_home"]

      # A Yes/No field, indicating whether or not the building is under construction. Empty string
      # if unknown.
      #
      # @return [String, nil]
      def under_construction = @hash["under_construction"]

      # Can be one of:
      #
      # @return [String, nil]
      def building_use = @hash["building_use"]

      # A Yes/No field, indicating whether the building is vacant. Empty string if unknown.
      #
      # @return [String, nil]
      def vacant = @hash["vacant"]

      # A Yes/No field, indicating whether the organisation is vacant. Empty string if unknown or
      # the address has no organisation.
      #
      # @return [String, nil]
      def org_vacant = @hash["org_vacant"]

      # The NACE Code for the Category.
      #
      # @return [String, nil]
      def nace_code = @hash["nace_code"]

      # Name of the NACE Category
      #
      # @return [String, nil]
      def nace_category = @hash["nace_category"]

      # Name of local authority
      #
      # @return [String, nil]
      def local_authority = @hash["local_authority"]

      # Unique Identifier for the Electoral Division, from the 2017 data.
      #
      # @return [String, nil]
      def ded_id = @hash["ded_id"]

      # Unique Identifier for the Small Area, from the 2017 data.
      #
      # @return [String, nil]
      def small_area_id = @hash["small_area_id"]

      # Unique Identifier for the townland, from the 2017 data.
      #
      # @return [String, nil]
      def townland_id = @hash["townland_id"]

      # Unique Identifier for the Gaeltacht area, from the 2017 data. There are 7 Gaeltacht areas.
      # Empty string if the address is not in a Gaeltacht.
      #
      # @return [String, nil]
      def gaeltacht_id = @hash["gaeltacht_id"]

      # An Post sorting information.
      #
      # @return [String, nil]
      def postaim_presort_61 = @hash["postaim_presort_61"]

      # An Post sorting information.
      #
      # @return [String, nil]
      def postaim_presort_152 = @hash["postaim_presort_152"]

      # An Post publicity post zone information.
      #
      # @return [String, nil]
      def publicity_post_zone = @hash["publicity_post_zone"]
    end
  end
end
