# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # Japan UPU Address
    #
    # A Japanese address from the Universal Postal Union's address file for Japan. Each address
    # carries its postal code, prefecture, city, district and neighbourhood, a block or house number
    # range and, where present, a building and an organisation name, in kanji, hiragana and Hepburn
    # romanisation.
    #
    # - Records are number ranges, not delivery points. One record covers `str_from_num` to
    #   `str_to_num` under the `str_evenodd` scheme, so a single record can stand for many premises.
    #   `address` is the one number selected from that range for the query, and `id` carries it
    #   after a `|`.
    # - There is no sub-premise detail. The finest elements are the block or house number and a
    #   building name. There is no unit, floor or sub-building field.
    # - The dataset carries no coordinates. `latitude` and `longitude` are always the empty string.
    # - The API indexes every address once per script, so the same address comes back as separate
    #   records with separate `id`s. `script` is `Hani` (kanji), `Hira` (hiragana) or `Latn`
    #   (Hepburn romanisation), and `language` is `ja` on all three. `en` is reserved for English
    #   building name synonyms and is not expected in practice.
    #
    # Conventions:
    #
    # - `line_1` is the block or house number alone and repeats `address`. There is no `line_2` or
    #   `line_3`. Build the rest of the address from `prefecture`, `city`, `district`,
    #   `neighbourhood` and `building_name`.
    # - A kanji or hiragana address is written as `〒`, the postcode, a space, then prefecture, city,
    #   district, neighbourhood, number and building name run together with no separators:
    #   `〒070-8006 北海道旭川市神楽六条十三丁目12-2`. A romanised address is the same elements comma separated
    #   after a bare postcode: `070-8006, Hokkaido, Asahikawa-shi, Kagura 6jo 13-Chome, 12-2`.
    # - On the romanised variant the API title cases the display fields and lower cases the Latin
    #   locality suffix before joining it on, giving `Asahikawa-shi` and `Nasu-machi`. The raw
    #   source fields are as supplied, so every `*_trans` field stays upper case.
    # - No field is null. A value the source does not carry is the empty string, and every field is
    #   present on every record.
    # - `id` is `upujp_` followed by a URL-safe base64 MD5 of the address line, suffixed `|` and the
    #   number when the record covers a range and one number has been resolved
    #   (`upujp_2ry6tOmv4gOAWU2v5CVxBw|12-2`).
    # - Alongside the resolved fields the record carries the source columns under their original
    #   names: `org_*` (organisation), `str_*` (street, number range and building), `sub_*`
    #   (district and neighbourhood) and `loc_*` (locality and administrative divisions 1 to 3).
    #   Most are empty for a typical residential address.
    class UpujpAddress < Model
      # Globally unique internally generated identifier for an address
      #
      # @return [String]
      def id = @hash["id"]

      # Indicates the provenance of an address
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

      # ISO 15924 script of the address elements.
      #
      # @return [String]
      def script = @hash["script"]

      # Address / House Number uniquely identifying the address along the specified street.
      #
      # @return [String]
      def address = @hash["address"]

      # The block or house number alone, identical to `address`. There is no `line_2` or `line_3`;
      # build the rest of the address from `prefecture`, `city`, `district`, `neighbourhood` and
      # `building_name`.
      #
      # @return [String]
      def line_1 = @hash["line_1"]

      # Preferred building name.
      #
      # @return [String]
      def building_name = @hash["building_name"]

      # Preferred neighbourhood name.
      #
      # @return [String]
      def neighbourhood = @hash["neighbourhood"]

      # Preferred district name.
      #
      # @return [String]
      def district = @hash["district"]

      # Preferred city name.
      #
      # @return [String]
      def city = @hash["city"]

      # Preferred prefecture name.
      #
      # @return [String]
      def prefecture = @hash["prefecture"]

      # Preferred postal code.
      #
      # @return [String]
      def postcode = @hash["postcode"]

      # The latitude of the address or postcode (WGS84).
      #
      # @return [String, Float]
      def latitude = @hash["latitude"]

      # The longitude of the address or postcode (WGS84).
      #
      # @return [String, Float]
      def longitude = @hash["longitude"]

      # The unique identifier of an organisation.
      #
      # @return [String]
      def org_id = @hash["org_id"]

      # Indicates the type of organisation.
      #
      # @return [String, Float]
      def org_type_ind = @hash["org_type_ind"]

      # Indicates the sub-type of the organisation.
      #
      # @return [String, Float]
      def org_sub_type_ind = @hash["org_sub_type_ind"]

      # Locality identifier for the organisation.
      #
      # @return [String]
      def org_loc_id = @hash["org_loc_id"]

      # District identifier for the organisation.
      #
      # @return [String]
      def org_dis_id = @hash["org_dis_id"]

      # Neighbourhood identifier for the organisation.
      #
      # @return [String]
      def org_nei_id = @hash["org_nei_id"]

      # Associated organisation identifier for the organisation.
      #
      # @return [String]
      def org_org_id = @hash["org_org_id"]

      # Name of the organisation.
      #
      # @return [String]
      def org_name = @hash["org_name"]

      # Translated name of the organisation in Latin script.
      #
      # @return [String]
      def org_name_trans = @hash["org_name_trans"]

      # Suffix of the locality for the organisation.
      #
      # @return [String]
      def org_loc_sfx = @hash["org_loc_sfx"]

      # Translated suffix of the locality for the organisation in Latin script.
      #
      # @return [String]
      def org_loc_sfx_trans = @hash["org_loc_sfx_trans"]

      # Address of the organisation.
      #
      # @return [String]
      def org_adr = @hash["org_adr"]

      # Translated address of the organisation in Latin script.
      #
      # @return [String]
      def org_adr_trans = @hash["org_adr_trans"]

      # Indicates whether the organisation has a post office box.
      #
      # @return [String, Float]
      def org_po_ind = @hash["org_po_ind"]

      # Post office box number or start of the post office box range associated with the
      # organisation.
      #
      # @return [String]
      def org_po_start = @hash["org_po_start"]

      # End of the post office box range associated with the organisation.
      #
      # @return [String]
      def org_po_end = @hash["org_po_end"]

      # Additional information about the organisation.
      #
      # @return [String]
      def org_dsc = @hash["org_dsc"]

      # Translated additional information about the organisation in Latin script.
      #
      # @return [String]
      def org_dsc_trans = @hash["org_dsc_trans"]

      # Postal code for the organisation.
      #
      # @return [String]
      def org_pcode = @hash["org_pcode"]

      # Final postal code for the organisation.
      #
      # @return [String]
      def org_pcode_fin = @hash["org_pcode_fin"]

      # Script used for the organisation name.
      #
      # @return [String]
      def org_script = @hash["org_script"]

      # Language used for the organisation name.
      #
      # @return [String]
      def org_language = @hash["org_language"]

      # Identifier of the street (not unique).
      #
      # @return [String]
      def str_id = @hash["str_id"]

      # Permanent identifier of the street.
      #
      # @return [String]
      def str_key = @hash["str_key"]

      # Locality identifier for the street.
      #
      # @return [String]
      def str_loc_id = @hash["str_loc_id"]

      # District identifier for the street.
      #
      # @return [String]
      def str_dis_id = @hash["str_dis_id"]

      # Neighbourhood identifier for the street.
      #
      # @return [String]
      def str_nei_id = @hash["str_nei_id"]

      # Associated organisation identifier for the street.
      #
      # @return [String]
      def str_org_id = @hash["str_org_id"]

      # Prefix of the street name.
      #
      # @return [String]
      def str_pfx = @hash["str_pfx"]

      # Translated prefix of the street name in Latin script.
      #
      # @return [String]
      def str_pfx_trans = @hash["str_pfx_trans"]

      # Preceding qualifier of the street name.
      #
      # @return [String]
      def str_qlf_pre = @hash["str_qlf_pre"]

      # Translated preceding qualifier of the street name in Latin script.
      #
      # @return [String]
      def str_qlf_pre_trans = @hash["str_qlf_pre_trans"]

      # Succeeding qualifier of the street name.
      #
      # @return [String]
      def str_qlf_suc = @hash["str_qlf_suc"]

      # Translated succeeding qualifier of the street name in Latin script.
      #
      # @return [String]
      def str_qlf_suc_trans = @hash["str_qlf_suc_trans"]

      # Name of the street.
      #
      # @return [String]
      def str_name = @hash["str_name"]

      # Translated name of the street in Latin script.
      #
      # @return [String]
      def str_name_trans = @hash["str_name_trans"]

      # Suffix of the locality for the street.
      #
      # @return [String]
      def str_loc_sfx = @hash["str_loc_sfx"]

      # Translated suffix of the locality for the street in Latin script.
      #
      # @return [String]
      def str_loc_sfx_trans = @hash["str_loc_sfx_trans"]

      # Type of the street.
      #
      # @return [String]
      def str_type = @hash["str_type"]

      # Translated type of the street in Latin script.
      #
      # @return [String]
      def str_type_trans = @hash["str_type_trans"]

      # Abbreviation of the street type.
      #
      # @return [String]
      def str_type_abv = @hash["str_type_abv"]

      # Translated abbreviation of the street type in Latin script.
      #
      # @return [String]
      def str_type_abv_trans = @hash["str_type_abv_trans"]

      # Permanent identifier of the address.
      #
      # @return [String]
      def str_adr_num_key = @hash["str_adr_num_key"]

      # Lowest address number on the street.
      #
      # @return [String, Float]
      def str_from_num = @hash["str_from_num"]

      # Lowest unit number on the street.
      #
      # @return [String]
      def str_from_unit = @hash["str_from_unit"]

      # Extension of the lowest address number on the street.
      #
      # @return [String]
      def str_from_alph = @hash["str_from_alph"]

      # Highest address number on the street.
      #
      # @return [String, Float]
      def str_to_num = @hash["str_to_num"]

      # Highest unit number on the street.
      #
      # @return [String]
      def str_to_unit = @hash["str_to_unit"]

      # Extension of the highest address number on the street.
      #
      # @return [String]
      def str_to_alph = @hash["str_to_alph"]

      # Indicates whether the address range for this street contains even numbers, odd numbers, or
      # both.
      #
      # @return [String, Float]
      def str_evenodd = @hash["str_evenodd"]

      # Additional information about the street.
      #
      # @return [String]
      def str_dsc = @hash["str_dsc"]

      # Translated additional information about the street in Latin script.
      #
      # @return [String]
      def str_dsc_trans = @hash["str_dsc_trans"]

      # Identifier of the building for the street.
      #
      # @return [String]
      def str_blg_id = @hash["str_blg_id"]

      # Name of the building for the street.
      #
      # @return [String]
      def str_blg_name = @hash["str_blg_name"]

      # Translated name of the building for the street in Latin script.
      #
      # @return [String]
      def str_blg_name_trans = @hash["str_blg_name_trans"]

      # Type of the building for the street.
      #
      # @return [String]
      def str_blg_type = @hash["str_blg_type"]

      # Translated type of the building for the street in Latin script.
      #
      # @return [String]
      def str_blg_type_trans = @hash["str_blg_type_trans"]

      # Additional information about the building for the street.
      #
      # @return [String]
      def str_blg_dsc = @hash["str_blg_dsc"]

      # Translated additional information about the building for the street in Latin script.
      #
      # @return [String]
      def str_blg_dsc_trans = @hash["str_blg_dsc_trans"]

      # Identifier of the associated street.
      #
      # @return [String]
      def str_ref_str_id = @hash["str_ref_str_id"]

      # Postal code for the street.
      #
      # @return [String]
      def str_pcode = @hash["str_pcode"]

      # Script used for the street name.
      #
      # @return [String]
      def str_script = @hash["str_script"]

      # Language used for the street name.
      #
      # @return [String]
      def str_language = @hash["str_language"]

      # Unique identifier of the district.
      #
      # @return [String]
      def sub_dis_id = @hash["sub_dis_id"]

      # Permanent identifier of the district.
      #
      # @return [String]
      def sub_dis_key = @hash["sub_dis_key"]

      # Locality identifier for the subdivision.
      #
      # @return [String]
      def sub_loc_id = @hash["sub_loc_id"]

      # Suffix of the locality for the subdivision.
      #
      # @return [String]
      def sub_loc_sfx = @hash["sub_loc_sfx"]

      # Translated suffix of the locality for the subdivision in Latin script.
      #
      # @return [String]
      def sub_loc_sfx_trans = @hash["sub_loc_sfx_trans"]

      # Name of the district.
      #
      # @return [String]
      def sub_dis_name = @hash["sub_dis_name"]

      # Translated name of the district in Latin script.
      #
      # @return [String]
      def sub_dis_name_trans = @hash["sub_dis_name_trans"]

      # Suffix of the district.
      #
      # @return [String]
      def sub_dis_sfx = @hash["sub_dis_sfx"]

      # Translated suffix of the district in Latin script.
      #
      # @return [String]
      def sub_dis_sfx_trans = @hash["sub_dis_sfx_trans"]

      # Additional information about the district.
      #
      # @return [String]
      def sub_dis_dsc = @hash["sub_dis_dsc"]

      # Translated additional information about the district in Latin script.
      #
      # @return [String]
      def sub_dis_dsc_trans = @hash["sub_dis_dsc_trans"]

      # Postal code for the district.
      #
      # @return [String]
      def sub_dis_pcode = @hash["sub_dis_pcode"]

      # Final postal code for the district.
      #
      # @return [String]
      def sub_dis_pcode_fin = @hash["sub_dis_pcode_fin"]

      # Identifier of the neighbourhood.
      #
      # @return [String]
      def sub_nei_id = @hash["sub_nei_id"]

      # Permanent identifier of the neighbourhood.
      #
      # @return [String]
      def sub_nei_key = @hash["sub_nei_key"]

      # Name of the neighbourhood.
      #
      # @return [String]
      def sub_nei_name = @hash["sub_nei_name"]

      # Translated name of the neighbourhood in Latin script.
      #
      # @return [String]
      def sub_nei_name_trans = @hash["sub_nei_name_trans"]

      # Suffix of the neighbourhood.
      #
      # @return [String]
      def sub_nei_sfx = @hash["sub_nei_sfx"]

      # Translated suffix of the neighbourhood in Latin script.
      #
      # @return [String]
      def sub_nei_sfx_trans = @hash["sub_nei_sfx_trans"]

      # Start of the range of zone numbers to which the neighbourhood postal code corresponds.
      #
      # @return [String]
      def sub_nei_zone_from = @hash["sub_nei_zone_from"]

      # End of the range of zone numbers to which the neighbourhood postal code corresponds.
      #
      # @return [String]
      def sub_nei_zone_to = @hash["sub_nei_zone_to"]

      # Additional information about the neighbourhood.
      #
      # @return [String]
      def sub_nei_dsc = @hash["sub_nei_dsc"]

      # Translated additional information about the neighbourhood in Latin script.
      #
      # @return [String]
      def sub_nei_dsc_trans = @hash["sub_nei_dsc_trans"]

      # Postal code for the neighbourhood.
      #
      # @return [String]
      def sub_nei_pcode = @hash["sub_nei_pcode"]

      # Script used for the subdivision names.
      #
      # @return [String]
      def sub_script = @hash["sub_script"]

      # Language used for the subdivision names.
      #
      # @return [String]
      def sub_language = @hash["sub_language"]

      # Unique identifier of the locality.
      #
      # @return [String]
      def loc_id = @hash["loc_id"]

      # Permanent identifier of the locality.
      #
      # @return [String]
      def loc_key = @hash["loc_key"]

      # Identifier of administrative division 1.
      #
      # @return [String]
      def loc_adm1_id = @hash["loc_adm1_id"]

      # Permanent identifier of administrative division 1.
      #
      # @return [String]
      def loc_adm1_key = @hash["loc_adm1_key"]

      # Name of administrative division 1.
      #
      # @return [String]
      def loc_adm1_name = @hash["loc_adm1_name"]

      # Translated name of administrative division 1 in Latin script.
      #
      # @return [String]
      def loc_adm1_name_trans = @hash["loc_adm1_name_trans"]

      # Suffix of administrative division 1.
      #
      # @return [String]
      def loc_adm1_sfx = @hash["loc_adm1_sfx"]

      # Translated suffix of administrative division 1 in Latin script.
      #
      # @return [String]
      def loc_adm1_sfx_trans = @hash["loc_adm1_sfx_trans"]

      # Abbreviation of administrative division 1.
      #
      # @return [String]
      def loc_adm1_abv = @hash["loc_adm1_abv"]

      # Translated abbreviation of administrative division 1 in Latin script.
      #
      # @return [String]
      def loc_adm1_abv_trans = @hash["loc_adm1_abv_trans"]

      # Identifier of administrative division 2.
      #
      # @return [String]
      def loc_adm2_id = @hash["loc_adm2_id"]

      # Permanent identifier of administrative division 2.
      #
      # @return [String]
      def loc_adm2_key = @hash["loc_adm2_key"]

      # Name of administrative division 2.
      #
      # @return [String]
      def loc_adm2_name = @hash["loc_adm2_name"]

      # Translated name of administrative division 2 in Latin script.
      #
      # @return [String]
      def loc_adm2_name_trans = @hash["loc_adm2_name_trans"]

      # Suffix of administrative division 2.
      #
      # @return [String]
      def loc_adm2_sfx = @hash["loc_adm2_sfx"]

      # Translated suffix of administrative division 2 in Latin script.
      #
      # @return [String]
      def loc_adm2_sfx_trans = @hash["loc_adm2_sfx_trans"]

      # Abbreviation of administrative division 2.
      #
      # @return [String]
      def loc_adm2_abv = @hash["loc_adm2_abv"]

      # Translated abbreviation of administrative division 2 in Latin script.
      #
      # @return [String]
      def loc_adm2_abv_trans = @hash["loc_adm2_abv_trans"]

      # Identifier of administrative division 3.
      #
      # @return [String]
      def loc_adm3_id = @hash["loc_adm3_id"]

      # Permanent identifier of administrative division 3.
      #
      # @return [String]
      def loc_adm3_key = @hash["loc_adm3_key"]

      # Name of administrative division 3.
      #
      # @return [String]
      def loc_adm3_name = @hash["loc_adm3_name"]

      # Translated name of administrative division 3 in Latin script.
      #
      # @return [String]
      def loc_adm3_name_trans = @hash["loc_adm3_name_trans"]

      # Suffix of administrative division 3.
      #
      # @return [String]
      def loc_adm3_sfx = @hash["loc_adm3_sfx"]

      # Translated suffix of administrative division 3 in Latin script.
      #
      # @return [String]
      def loc_adm3_sfx_trans = @hash["loc_adm3_sfx_trans"]

      # Abbreviation of administrative division 3.
      #
      # @return [String]
      def loc_adm3_abv = @hash["loc_adm3_abv"]

      # Translated abbreviation of administrative division 3 in Latin script.
      #
      # @return [String]
      def loc_adm3_abv_trans = @hash["loc_adm3_abv_trans"]

      # Name of the locality.
      #
      # @return [String]
      def loc_name = @hash["loc_name"]

      # Translated name of the locality in Latin script.
      #
      # @return [String]
      def loc_name_trans = @hash["loc_name_trans"]

      # Suffix of the locality.
      #
      # @return [String]
      def loc_sfx = @hash["loc_sfx"]

      # Translated suffix of the locality in Latin script.
      #
      # @return [String]
      def loc_sfx_trans = @hash["loc_sfx_trans"]

      # Postal code of the locality.
      #
      # @return [String]
      def loc_pcode = @hash["loc_pcode"]

      # Final postal code of the locality.
      #
      # @return [String]
      def loc_pcode_fin = @hash["loc_pcode_fin"]

      # Additional information about the locality.
      #
      # @return [String]
      def loc_dsc = @hash["loc_dsc"]

      # Translated additional information about the locality in Latin script.
      #
      # @return [String]
      def loc_dsc_trans = @hash["loc_dsc_trans"]

      # Script used for the locality names.
      #
      # @return [String]
      def loc_script = @hash["loc_script"]

      # Language used for the locality names.
      #
      # @return [String]
      def loc_language = @hash["loc_language"]
    end
  end
end
