# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # AddressBase Core Address
    #
    # An address from Ordnance Survey's AddressBase Core, a flat cut of the approved addresses in
    # Great Britain. Each record is one UPRN drawn from the local authority gazetteers: the National
    # Land and Property Gazetteer for England and Wales, the One Scotland Address Gazetteer for
    # Scotland. It carries the Royal Mail delivery point where one has been matched, property-level
    # coordinates, a classification (`classification_code`), the key identifiers (`uprn`,
    # `parent_uprn`, `udprn`, `usrn`, `toid`), the contributing authority (`gss_code`), coordinate
    # quality (`rpc`) and the change the latest supply applied (`change_code`). Ordnance Survey
    # publishes around 35 million records and refreshes them weekly.
    #
    # How it differs from the neighbouring datasets:
    #
    # - **AddressBase Premium** (`abp`) is the full gazetteer: around 40 million UPRNs including
    #   historic and provisional records, the local authority address breakdown (`pao_*`, `sao_*`),
    #   lifecycle (`logical_status`, `blpu_state`), Welsh alternatives, the street record and cross
    #   references to the Valuation Office Agency and ONS, refreshed every six weeks. AddressBase
    #   Core carries none of these. Use it when one approved address per UPRN, with coordinates and
    #   a classification, is enough.
    # - **Royal Mail PAF** (`paf`) lists delivery points only, keyed by UDPRN. AddressBase Core keys
    #   on UPRN and also holds non-postal objects (substations, car parks, land parcels, parent
    #   shells) with no delivery point. On those records `udprn` is `0` and `delivery_point_suffix`
    #   is empty. Where a record matches PAF, `ab` renders the same `line_1` to `line_3` as `paf`
    #   for that UDPRN, bar a handful of records with a trailing range in the building name, which
    #   AddressBase Core keeps whole.
    # - The Ordnance Survey end of life notice for autumn 2027 covers AddressBase and AddressBase
    #   Plus, not AddressBase Core.
    class AbAddress < Model
      # Globally unique internally generated identifier for an address
      #
      # @return [String]
      def id = @hash["id"]

      # 3-letter country code (ISO 3166-1)
      #
      # @return [String]
      def country_iso = @hash["country_iso"]

      # Indicates the provenance of an address
      #
      # @return [String]
      def dataset = @hash["dataset"]

      # Language represented by 2-letter ISO Code (639-1)
      #
      # @return [String]
      def language = @hash["language"]

      # First Address Line. Often contains premise and thoroughfare information. In the case of a
      # commercial premise, the first line is always the full name of the registered organisation.
      # Never empty.
      #
      # @return [String]
      def line_1 = @hash["line_1"]

      # Second Address Line. Often contains thoroughfare and locality information. May be empty
      #
      # @return [String]
      def line_2 = @hash["line_2"]

      # Third address line. Takes the address elements left after `line_1` and `line_2` are filled;
      # where the address needs more than three lines the remaining elements are joined into
      # `line_3`, comma separated. May be empty.
      #
      # @return [String]
      def line_3 = @hash["line_3"]

      # A pre-computed string which sensibly combines the building name, sub-building and building
      # number fields into a single, simple premise string. Ideal if you want to pull premise
      # information and thoroughfare information separately instead of using the address lines.
      #
      # @return [String]
      def premise = @hash["premise"]

      # Unique Property Reference Number (UPRN) assigned by the LLPG Custodian or Ordnance Survey.
      #
      # @return [String]
      def uprn = @hash["uprn"]

      # Royal Mail's Unique Delivery Point Reference Number (UDPRN). `0` where the record has no
      # matching PAF delivery point.
      #
      # @return [Integer]
      def udprn = @hash["udprn"]

      # UPRN of the parent record where a parent-child relationship exists. Empty where the record
      # has no parent.
      #
      # @return [String]
      def parent_uprn = @hash["parent_uprn"]

      # Unique Street Reference Number assigned by the Street Name and Numbering Custodian or by
      # Ordnance Survey, depending on the address record.
      #
      # @return [Integer]
      def usrn = @hash["usrn"]

      # The Topographic Identifier taken from OS MasterMap Topography Layer. This TOID is assigned
      # to the UPRN by performing a spatial intersection between the two identifiers. It consists of
      # the letters 'osgb' followed by up to sixteen digits. May be empty.
      #
      # @return [String]
      def toid = @hash["toid"]

      # A code that describes the classification of the address record to a maximum of a secondary
      # level. The first letter is the primary class (e.g. `R` residential, `C` commercial, `L`
      # land), the second the secondary class (e.g. `RD` dwelling).
      #
      # @return [String]
      def classification_code = @hash["classification_code"]

      # A value in metres defining the x location in accordance with the British National Grid.
      #
      # @return [Float]
      def eastings = @hash["eastings"]

      # A value in metres defining the y location in accordance with the British National Grid.
      #
      # @return [Float]
      def northings = @hash["northings"]

      # A value defining the Latitude location in accordance with the ETRS89 coordinate reference
      # system.
      #
      # @return [Float]
      def latitude = @hash["latitude"]

      # A value defining the Longitude location in accordance with the ETRS89 coordinate reference
      # system.
      #
      # @return [Float]
      def longitude = @hash["longitude"]

      # A single attribute containing text concatenation of the address elements separated by a
      # comma.
      #
      # @return [String]
      def single_address_line = @hash["single_address_line"]

      # Street / Road name for the address record.
      #
      # @return [String]
      def street_name = @hash["street_name"]

      # A locality defines an area or geographical identifier within a town, village or hamlet.
      # Locality represents the lower level geographical area. The locality field should be used in
      # conjunction with the town name and street description fields to uniquely identify a
      # geographic area where there may be more than one within an administrative area.
      #
      # @return [String]
      def locality = @hash["locality"]

      # Geographical town name assigned by the Local Authority. Note this can differ from the post
      # town assigned by Royal Mail.
      #
      # @return [String]
      def town_name = @hash["town_name"]

      # A two-character code uniquely identifying an individual delivery point within a postcode,
      # assigned by Royal Mail. May be empty.
      #
      # @return [String]
      def delivery_point_suffix = @hash["delivery_point_suffix"]

      # The town or city in which the Royal Mail sorting office servicing this address record is
      # located.
      #
      # @return [String]
      def post_town = @hash["post_town"]

      # The Office for National Statistics Governmental Statistical Service (GSS) code representing
      # the contributing Local Authority.
      #
      # @return [String]
      def gss_code = @hash["gss_code"]

      # Representative Point Code describes the accuracy of the coordinate that has been allocated
      # to the UPRN as indicated by the Local Authority and enhanced using large scale OS data.
      #
      # @return [Integer]
      def rpc = @hash["rpc"]

      # The latest date on which any of the attributes on this record were last changed.
      #
      # @return [String]
      def last_update_date = @hash["last_update_date"]

      # Third level of geographic area name to record island names where appropriate. May be empty.
      #
      # @return [String]
      def island = @hash["island"]

      # The type of change last applied to the record. `I` insert, `U` update, `D` delete.
      #
      # @return [String]
      def change_code = @hash["change_code"]

      # The building name is a description applied to a single address or a group of addresses. May
      # be empty.
      #
      # @return [String]
      def building_name = @hash["building_name"]

      # The building number is a number or range of numbers given to a single address or a group of
      # addresses. May be empty.
      #
      # @return [String]
      def building_number = @hash["building_number"]

      # The sub-building name and/or number for the address record. May be empty.
      #
      # @return [String]
      def sub_building = @hash["sub_building"]

      # A postcode assigned by Royal Mail for the address record.
      #
      # @return [String]
      def postcode = @hash["postcode"]

      # Text concatenation of 'PO BOX' and the Post Office Box (PO Box) number or 'BFPO' and the
      # British Forces Post Office number. May be empty.
      #
      # @return [String]
      def po_box = @hash["po_box"]

      # The organisation name is the business name given, when appropriate, to an address record.
      # May be empty.
      #
      # @return [String]
      def organisation = @hash["organisation"]

      # Full country names (ISO 3166)
      #
      # @return [String]
      def country = @hash["country"]

      # Since postal, administrative or traditional counties may not apply to some addresses, the
      # county field is designed to return whatever county data is available. Normally, the postal
      # county is returned. If this is not present, the county field will fall back to the
      # administrative county. If the administrative county is also not present, the county field
      # will fall back to the traditional county. May be empty in cases where no administrative,
      # postal or traditional county is present.
      #
      # @return [String]
      def county = @hash["county"]

      # The current district/unitary authority to which the postcode has been assigned.
      #
      # @return [String]
      def district = @hash["district"]

      # The current administrative/electoral area to which the postcode has been assigned. May be
      # empty for a small number of addresses.
      #
      # @return [String]
      def ward = @hash["ward"]

      # Traditional counties are provided by the Association of British Counties. It is historical
      # data, and can date from the 1800s. May be empty.
      #
      # @return [String]
      def traditional_county = @hash["traditional_county"]

      # The current administrative county to which the postcode has been assigned.
      #
      # @return [String]
      def administrative_county = @hash["administrative_county"]

      # Postal counties were used for the distribution of mail before the Postcode system was
      # introduced in the 1970s. The Former Postal County was the Administrative County at the time.
      # This data rarely changes. May be empty.
      #
      # @return [String]
      def postal_county = @hash["postal_county"]
    end
  end
end
