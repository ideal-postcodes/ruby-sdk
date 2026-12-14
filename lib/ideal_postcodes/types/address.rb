# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # Address
    #
    # The standard Ideal Postcodes address, which maps both UK and International addresses.
    #
    # Its fields follow the layout UK address databases typically use, and much of it reflects Royal
    # Mail's Postcode Address File, the UK's primary address database.
    #
    # The API converts non-UK addresses into the same UK layout so international addresses will also
    # seamlessly insert into a standard address database. Fidelity to the local details is retained
    # with the `native` address field.
    #
    # Pay attention to the address lines (`line_1`, `line_2` and `line_3`), post town, postcode,
    # county and country. Together they are all you need to identify an address uniquely, in the UK
    # or as an international address.
    #
    # For international addresses, cities map to `post_town` and states map to `county`.
    #
    # Every address carries a `native` object: the raw record from its source dataset, exactly as
    # the dataset supplies it, with local detail the standard fields cannot hold. E.g.
    #
    # - ECAD records say whether an address sits in a Gaeltacht (Irish-speaking) district and
    #   whether the building is residential or commercial
    # - USPS records carry the carrier route and congressional district
    # - Kadaster records carry the floor area, year of completion and use (residential, office,
    #   retail)
    #
    # The postcode and address list endpoints return the older `AddressListItem` shape instead,
    # where `native` is absent for the Royal Mail PAF family.
    class Address < Model
      # Globally unique internally generated identifier for an address
      #
      # @return [String]
      def id = @hash["id"]

      # Indicates the provenance of an address.
      #
      # @return [String]
      def dataset = @hash["dataset"]

      # 3-letter country code (ISO 3166-1)
      #
      # @return [String]
      def country_iso = @hash["country_iso"]

      # 2-letter country code (ISO 3166-1)
      #
      # @return [String]
      def country_iso_2 = @hash["country_iso_2"]

      # Full country names (ISO 3166)
      #
      # @return [String]
      def country = @hash["country"]

      # Language represented by 2-letter ISO Code (639-1)
      #
      # @return [String]
      def language = @hash["language"]

      # First address line. Often contains premise and thoroughfare information. For a commercial
      # premise the first line is the full name of the registered organisation. Never empty.
      #
      # @return [String]
      def line_1 = @hash["line_1"]

      # Second address line. Often contains thoroughfare and locality information. May be empty.
      #
      # @return [String]
      def line_2 = @hash["line_2"]

      # Third address line. Takes the address elements left after `line_1` and `line_2` are filled;
      # where the address needs more than three lines the remaining elements are joined into
      # `line_3`, comma separated. May be empty.
      #
      # @return [String]
      def line_3 = @hash["line_3"]

      # The town or city used to route mail to the address. For UK addresses this is the Royal Mail
      # post town, which is a routing instruction rather than the nearest town geographically.
      # Present on every address.
      #
      # @return [String]
      def post_town = @hash["post_town"]

      # Correctly formatted postcode. Capitalised and spaced. Empty (`""`) where the address has no
      # postcode.
      #
      # @return [String]
      def postcode = @hash["postcode"]

      # Whatever county data is available for the address. Normally the postal county. If that is
      # not present it falls back to the administrative county, then to the traditional county. May
      # be empty where none of the three is present.
      #
      # @return [String]
      def county = @hash["county"]

      # Short code representing the county or province. May be empty (`""`)
      #
      # @return [String]
      def county_code = @hash["county_code"]

      # UPRN stands for Unique Property Reference Number and is maintained by the Ordnance Survey
      # (OS). Local governments in the UK have allocated a unique number for each piece of land or
      # property.
      #
      # @return [String]
      def uprn = @hash["uprn"]

      # UDPRN stands for 'Unique Delivery Point Reference Number'. Royal Mail assigns a unique UDPRN
      # code for each premise on PAF. Simple, unique reference number for each Delivery Point.
      # Unlikely to be reused when an address expires.
      #
      # @return [Integer, String]
      def udprn = @hash["udprn"]

      # A small minority of individual premises (as identified by a UDPRN) may have multiple
      # occupants behind the same letterbox. These are known as Multiple Residence occupants and can
      # be queried via the Multiple Residence dataset. Simple, unique reference number for each
      # Multiple Residence occupant.
      #
      # @return [String, Float]
      def umprn = @hash["umprn"]

      # The first part of a postcode is known as the outward code. e.g. The outward code of BR8 7RE
      # is BR8. Enables mail to be sorted to the correct local area for delivery. This part of the
      # code contains the area and the district to which the mail is to be delivered, e.g. 'PO1',
      # 'SW1A' or 'B23'.
      #
      # @return [String]
      def postcode_outward = @hash["postcode_outward"]

      # The second part of a postcode is known as the inward code. e.g. The inward code of BR8 7RE
      # is 7RE.
      #
      # @return [String]
      def postcode_inward = @hash["postcode_inward"]

      # A locality that qualifies the thoroughfare. Used where the same thoroughfare name occurs
      # more than once in a post town and no dependant thoroughfare distinguishes them. May be
      # empty.
      #
      # @return [String]
      def dependant_locality = @hash["dependant_locality"]

      # Supplements dependant locality. Supplied where the dependant locality itself occurs twice in
      # the same locality. May be empty.
      #
      # @return [String]
      def double_dependant_locality = @hash["double_dependant_locality"]

      # Also known as the street or road name. May be empty.
      #
      # @return [String]
      def thoroughfare = @hash["thoroughfare"]

      # Supplements thoroughfare. Used where a thoroughfare name occurs twice in the same post town,
      # to identify the address uniquely. May be empty.
      #
      # @return [String]
      def dependant_thoroughfare = @hash["dependant_thoroughfare"]

      # Number identifying the premise on a thoroughfare or dependant thoroughfare. May be empty.
      #
      # @return [String]
      def building_number = @hash["building_number"]

      # Name of a residential or commercial premise. May be empty.
      #
      # @return [String]
      def building_name = @hash["building_name"]

      # Identifies a unit where a premise is split into flats, apartments or business units. Cannot
      # be present without either building_name or building_number. E.g. Flat 1, A, 10B. May be
      # empty.
      #
      # @return [String]
      def sub_building_name = @hash["sub_building_name"]

      # PO Box number for the address, occasionally a combination of numbers and letters. Allocated
      # to Large User postcodes only. May be empty.
      #
      # @return [String]
      def po_box = @hash["po_box"]

      # Supplements organisation name to identify a department within the organisation. May be
      # empty.
      #
      # @return [String]
      def department_name = @hash["department_name"]

      # Name of the business or organisation at this address. May be empty.
      #
      # @return [String]
      def organisation_name = @hash["organisation_name"]

      # Royal Mail postcode user type. UK addresses only.
      #
      # @return [String]
      def postcode_type = @hash["postcode_type"]

      # `Y` where an organisation is present at a small user postcode. Empty (`""`) otherwise. UK
      # addresses only.
      #
      # @return [String]
      def su_organisation_indicator = @hash["su_organisation_indicator"]

      # Two-character code (the first numeric, the second alphabetical) which, added to the
      # postcode, uniquely identifies a delivery point. May be reused once a delivery point is
      # deleted, though not until every remaining code in the range has been allocated. Always `1A`
      # for a large user postcode, since each large user has its own postcode. Empty (`""`) where
      # not available.
      #
      # @return [String]
      def delivery_point_suffix = @hash["delivery_point_suffix"]

      # A pre-computed string which sensibly combines building_number, building_name and
      # sub_building_name. Those three fields hold raw dataset values and can be difficult to parse
      # if you are unaware of how they work together, so we also provide this single, simple premise
      # string. Ideal if you want to pull premise information and thoroughfare information
      # separately instead of using our address lines data.
      #
      # @return [String]
      def premise = @hash["premise"]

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

      # Traditional counties are provided by the Association of British Counties. It is historical
      # data, and can date from the 1800s. May be empty.
      #
      # @return [String]
      def traditional_county = @hash["traditional_county"]

      # The current district/unitary authority to which the postcode has been assigned. May be
      # empty.
      #
      # @return [String]
      def district = @hash["district"]

      # The current administrative/electoral area to which the postcode has been assigned. May be
      # empty for a small number of addresses.
      #
      # @return [String]
      def ward = @hash["ward"]

      # The longitude of the address or postcode (WGS84).
      #
      # @return [String, Float]
      def longitude = @hash["longitude"]

      # The latitude of the address or postcode (WGS84).
      #
      # @return [String, Float]
      def latitude = @hash["latitude"]

      # Eastings reference using the [Ordnance Survey National Grid reference
      # system](https://en.wikipedia.org/wiki/Ordnance_Survey_National_Grid).
      #
      # @return [String, Float]
      def eastings = @hash["eastings"]

      # Northings reference using the [Ordnance Survey National Grid reference
      # system](https://en.wikipedia.org/wiki/Ordnance_Survey_National_Grid).
      #
      # @return [String, Float]
      def northings = @hash["northings"]

      # The raw dataset record backing an address, exactly as the dataset supplies it. One schema
      # per dataset; `dataset` on the record says which.
      #
      # @return [Model, Hash{String => Object}, nil] A {Types::NativeRecord} variant.
      def native = read("native") { |v| Types::NativeRecord.from_hash(v) }
    end
  end
end
