# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # AddressBase Premium Address
    #
    # A property record from Ordnance Survey's AddressBase Premium, Ordnance Survey's most detailed
    # address dataset for Great Britain. Each record is a Basic Land and Property Unit (BLPU) keyed
    # by its UPRN. Alongside the Royal Mail delivery point it carries the local authority address
    # (`pao_*`, `sao_*`, `usrn`), classification (`classification_code`), lifecycle
    # (`logical_status`, `blpu_state`), coordinates, Welsh alternatives (`welsh_*`), the street
    # record (`street_*`) and cross references to OS MasterMap (`toid`), the Valuation Office Agency
    # (`council_tax_ref`, `ndr_ref`) and ONS (`ons_ward_code`, `ons_parish_code`). Ordnance Survey
    # publishes around 40 million records and refreshes them every six weeks.
    #
    # How it differs from the neighbouring datasets:
    #
    # - **AddressBase Core** (`ab`) is a weekly, flat cut of the current approved records: one row
    #   per UPRN with coordinates, a two-character classification and the key identifiers. It
    #   carries no history, no provisional records, no Welsh alternatives, no local authority
    #   address breakdown and no street, VOA or ONS cross references.
    # - **Royal Mail PAF** (`paf`) lists delivery points, keyed by UDPRN. The vast majority of PAF
    #   addresses are matched to a UPRN, but there will always be a small number (~1%) with no
    #   corresponding record on AddressBase Premium. PAF holds around 30 million GB delivery points
    #   against AddressBase Premium's 40 million UPRNs; the difference is non-postal objects
    #   (substations, car parks, sites under construction), provisional and historic records. Every
    #   GB PAF delivery point appears here as the `dpa_*` record.
    # - **OS NGD Address** carries the same content restructured into feature types with daily
    #   currency. AddressBase Premium is not being retired. The Ordnance Survey end of life notice
    #   for autumn 2027 covers AddressBase and AddressBase Plus only.
    class AbpAddress < Model
      # Unique Property Reference Number - a persistent identifier for a Basic Land and Property
      # Unit (BLPU). Up to 12 digits. Primary key for the BLPU spine. Carried as a string to
      # preserve precision (12-digit values can exceed Number.MAX_SAFE_INTEGER).
      #
      # @return [String]
      def uprn = @hash["uprn"]

      # UPRN of the parent record where a parent-child relationship exists (flats sharing a building
      # entrance, sub-units of a parent property).
      #
      # @return [String, nil]
      def parent_uprn = @hash["parent_uprn"]

      # Logical lifecycle status of the BLPU. `1` Approved, `6` Provisional, `8` Historical. BLPU
      # records do not take value `3` (alternative).
      #
      # @return [Integer]
      def logical_status = @hash["logical_status"]

      # Physical state of the BLPU. `1` Under construction, `2` In use, `3` Unoccupied / vacant /
      # derelict, `4` No longer existing, `6` Planning permission granted.
      #
      # @return [String, nil]
      def blpu_state = @hash["blpu_state"]

      # Date the BLPU achieved its current state.
      #
      # @return [String, nil]
      def blpu_state_date = @hash["blpu_state_date"]

      # Country containing the BLPU, determined by intersection with OS Boundary-Line. `E` England,
      # `W` Wales, `S` Scotland, `N` Northern Ireland, `L` Channel Islands, `M` Isle of Man, `J` not
      # assigned to a country.
      #
      # @return [String]
      def country = @hash["country"]

      # Latitude coordinate in the ETRS89 coordinate reference system.
      #
      # @return [Float]
      def latitude = @hash["latitude"]

      # Longitude coordinate in the ETRS89 coordinate reference system.
      #
      # @return [Float]
      def longitude = @hash["longitude"]

      # X location in metres on the OSGB36 British National Grid (precision 8, scale 2).
      #
      # @return [Float]
      def x_coordinate = @hash["x_coordinate"]

      # Y location in metres on the OSGB36 British National Grid (precision 9, scale 2).
      #
      # @return [Float]
      def y_coordinate = @hash["y_coordinate"]

      # Representative Point Code - reliability of the BLPU's coordinate, as assessed by the local
      # authority custodian. `1` Central internal, `2` General internal, `3` Transitional, `4`
      # Street location, `5` Postcode unit, `9` Low accuracy.
      #
      # @return [Integer, nil]
      def rpc = @hash["rpc"]

      # 4-digit identifier of the Local Authority responsible for maintaining the record.
      #
      # @return [Integer]
      def local_custodian_code = @hash["local_custodian_code"]

      # Whether the address can receive mail per AddressBase rules. `D` linked to PAF, `N` not a
      # postal address, `C` postal with a PAF-linked parent, `L` postal based on Local Authority
      # information.
      #
      # @return [String]
      def addressbase_postal = @hash["addressbase_postal"]

      # Royal Mail PAF postcode, locally assigned by the custodian, or spatially derived where no
      # PAF match exists. Up to 8 characters.
      #
      # @return [String]
      def postcode_locator = @hash["postcode_locator"]

      # Count of child UPRNs for this record where parent-child relationships exist.
      #
      # @return [Integer]
      def multi_occ_count = @hash["multi_occ_count"]

      # Date the address record was inserted into the database.
      #
      # @return [String, nil]
      def blpu_start_date = @hash["blpu_start_date"]

      # Date the address record was closed in the database.
      #
      # @return [String, nil]
      def blpu_end_date = @hash["blpu_end_date"]

      # Date of the most recent attribute change on the BLPU record.
      #
      # @return [String, nil]
      def blpu_last_update_date = @hash["blpu_last_update_date"]

      # Date the record was inserted into the Local Authority database.
      #
      # @return [String, nil]
      def blpu_entry_date = @hash["blpu_entry_date"]

      # Royal Mail's Unique Delivery Point Reference Number - primary key for the Delivery Point
      # Address (DPA) record. Up to 8 digits. NULL for non-postal UPRNs.
      #
      # @return [String, nil]
      def udprn = @hash["udprn"]

      # Royal Mail-recognised organisation name from DPA, falling back to the AddressBase
      # Organisation record's `organisation` when DPA is absent. Title-cased.
      #
      # @return [String, nil]
      def organisation_name = @hash["organisation_name"]

      # Registered legal name from the AddressBase Organisation record.
      #
      # @return [String, nil]
      def legal_name = @hash["legal_name"]

      # Subdivision of an organisation that receives mail at a distinct delivery point. Requires
      # `organisation_name` to be present. Title-cased.
      #
      # @return [String, nil]
      def department_name = @hash["department_name"]

      # Property subdivision identifier (e.g. flat number). Requires `building_name` or
      # `building_number`. Title-cased. Falls back to the LPI's `sao_text` when there is no delivery
      # point.
      #
      # @return [String, nil]
      def sub_building_name = @hash["sub_building_name"]

      # Descriptive name applied to a single building or small group of buildings. Title-cased.
      # Falls back to the LPI's SAO number/range plus `pao_text` when there is no delivery point.
      #
      # @return [String, nil]
      def building_name = @hash["building_name"]

      # Numeric identifier for a single building or small group of buildings. Complex number formats
      # (e.g. "12A") go in `building_name` or `sub_building_name`. Falls back to the LPI's
      # `pao_start_number` when there is no delivery point and that number is a bare integer - a
      # suffixed or ranged PAO number is folded onto `thoroughfare` instead.
      #
      # @return [Integer, nil]
      def building_number = @hash["building_number"]

      # Named thoroughfare within another named thoroughfare. Requires `thoroughfare` to be present.
      # Title-cased.
      #
      # @return [String, nil]
      def dependent_thoroughfare = @hash["dependent_thoroughfare"]

      # Road, track or named access route with Royal Mail delivery points. Title-cased. Falls back
      # to the LPI street's `street_description` (with a suffixed or ranged PAO number prefixed)
      # when there is no delivery point.
      #
      # @return [String, nil]
      def thoroughfare = @hash["thoroughfare"]

      # Estate or area name used to distinguish similar thoroughfares within a dependent locality.
      # Requires `dependent_locality`. Title-cased.
      #
      # @return [String, nil]
      def double_dependent_locality = @hash["double_dependent_locality"]

      # Subdivision of a post town to differentiate same-name thoroughfares. Title-cased. Falls back
      # to the LPI street's `street_locality` when there is no delivery point.
      #
      # @return [String, nil]
      def dependent_locality = @hash["dependent_locality"]

      # Town or city of the Royal Mail sorting office serving this record. Capitalised. Falls back
      # to the LPI street's `street_town` when there is no delivery point; NULL when neither is
      # present.
      #
      # @return [String, nil]
      def post_town = @hash["post_town"]

      # Royal Mail postcode from DPA, falling back to BLPU's `postcode_locator` when no Royal Mail
      # delivery point exists. Uppercased, with single space between outward and inward portions.
      #
      # @return [String]
      def postcode = @hash["postcode"]

      # Royal Mail postal-user category. `S` Small user (e.g. a residential property), `L` Large
      # user (e.g. a large commercial company).
      #
      # @return [String, nil]
      def postcode_type = @hash["postcode_type"]

      # Two-character code uniquely identifying an individual delivery point within a postcode
      # (Royal Mail DPS).
      #
      # @return [String, nil]
      def delivery_point_suffix = @hash["delivery_point_suffix"]

      # Post Office Box number.
      #
      # @return [String, nil]
      def po_box_number = @hash["po_box_number"]

      # Welsh translation of `dependent_thoroughfare`. Requires `welsh_thoroughfare`.
      #
      # @return [String, nil]
      def welsh_dependent_thoroughfare = @hash["welsh_dependent_thoroughfare"]

      # Welsh translation of `thoroughfare`.
      #
      # @return [String, nil]
      def welsh_thoroughfare = @hash["welsh_thoroughfare"]

      # Welsh translation of `double_dependent_locality`. Requires `welsh_dependent_locality`.
      #
      # @return [String, nil]
      def welsh_double_dependent_locality = @hash["welsh_double_dependent_locality"]

      # Welsh translation of `dependent_locality`.
      #
      # @return [String, nil]
      def welsh_dependent_locality = @hash["welsh_dependent_locality"]

      # Welsh translation of `post_town`.
      #
      # @return [String, nil]
      def welsh_post_town = @hash["welsh_post_town"]

      # Date the PAF record was processed into the database.
      #
      # @return [String, nil]
      def dpa_process_date = @hash["dpa_process_date"]

      # Date the address record was matched to the Delivery Point Address.
      #
      # @return [String, nil]
      def dpa_start_date = @hash["dpa_start_date"]

      # Date the PAF record no longer existed in the database.
      #
      # @return [String, nil]
      def dpa_end_date = @hash["dpa_end_date"]

      # Date any attribute on the DPA record was last changed.
      #
      # @return [String, nil]
      def dpa_last_update_date = @hash["dpa_last_update_date"]

      # Date the PAF record was first loaded by GeoPlace.
      #
      # @return [String, nil]
      def dpa_entry_date = @hash["dpa_entry_date"]

      # Current AddressBase classification code, passed through verbatim at whatever level the
      # custodian recorded. Usually tertiary (e.g. `RD03` semi-detached, `RD04` terraced, `RD06`
      # self-contained flat, `CR01` retail), but can be quaternary (`LP03PA`), secondary (`RD`) or
      # primary (`C`). Match on prefix rather than equality. Top-level categories: `R` Residential,
      # `C` Commercial, `L` Land, `M` Military, `O` Other, `P` Parent shell, `U` Unclassified, `X`
      # Dual use, `Z` Object of interest. NULL when no current classification row exists for the
      # UPRN.
      #
      # @return [String, nil]
      def classification_code = @hash["classification_code"]

      # Name of the classification scheme applied to this record.
      #
      # @return [String, nil]
      def class_scheme = @hash["class_scheme"]

      # Version number of the classification scheme in use (e.g. `1.0`).
      #
      # @return [Float, nil]
      def scheme_version = @hash["scheme_version"]

      # Date the classification record was first loaded into the database.
      #
      # @return [String, nil]
      def classification_start_date = @hash["classification_start_date"]

      # Date the classification record ceased to exist.
      #
      # @return [String, nil]
      def classification_end_date = @hash["classification_end_date"]

      # Date of the most recent attribute change on the classification record.
      #
      # @return [String, nil]
      def classification_last_update_date = @hash["classification_last_update_date"]

      # Date the associated address record was inserted into the Local Authority database.
      #
      # @return [String, nil]
      def classification_entry_date = @hash["classification_entry_date"]

      # Date the organisation record was initially loaded into the database.
      #
      # @return [String, nil]
      def organisation_start_date = @hash["organisation_start_date"]

      # Date the organisation record ceased to exist.
      #
      # @return [String, nil]
      def organisation_end_date = @hash["organisation_end_date"]

      # Date of the most recent attribute change on the organisation record.
      #
      # @return [String, nil]
      def organisation_last_update_date = @hash["organisation_last_update_date"]

      # Date the UPRN was entered into the Local Authority database.
      #
      # @return [String, nil]
      def organisation_entry_date = @hash["organisation_entry_date"]

      # Unique identifier and primary key for the LPI record.
      #
      # @return [String, nil]
      def lpi_key = @hash["lpi_key"]

      # Language used for this LPI record. `ENG` English, `CYM` Welsh, `GAE` Gaelic (Scottish),
      # `BIL` Bilingual.
      #
      # @return [String, nil]
      def lpi_language = @hash["lpi_language"]

      # Logical status of the LPI record. `1` Approved, `3` Alternative, `6` Provisional, `8`
      # Historical.
      #
      # @return [Integer, nil]
      def lpi_logical_status = @hash["lpi_logical_status"]

      # Date the LPI was first loaded into the database.
      #
      # @return [String, nil]
      def lpi_start_date = @hash["lpi_start_date"]

      # Date the LPI record ceased to exist.
      #
      # @return [String, nil]
      def lpi_end_date = @hash["lpi_end_date"]

      # Date of the most recent attribute change on the LPI record.
      #
      # @return [String, nil]
      def lpi_last_update_date = @hash["lpi_last_update_date"]

      # Date the LPI record was inserted into the Local Authority database.
      #
      # @return [String, nil]
      def lpi_entry_date = @hash["lpi_entry_date"]

      # Number of the Secondary Addressable Object, or range start. Requires `pao_start_number` or
      # `pao_text` to be present.
      #
      # @return [Integer, nil]
      def sao_start_number = @hash["sao_start_number"]

      # Suffix appended to `sao_start_number`. Requires `sao_start_number`.
      #
      # @return [String, nil]
      def sao_start_suffix = @hash["sao_start_suffix"]

      # End number of the SAO range. Requires `sao_start_number`.
      #
      # @return [Integer, nil]
      def sao_end_number = @hash["sao_end_number"]

      # Suffix appended to `sao_end_number`. Requires `sao_end_number`.
      #
      # @return [String, nil]
      def sao_end_suffix = @hash["sao_end_suffix"]

      # Building name or description for the Secondary Addressable Object (e.g. "FLAT 1", "UNIT B").
      # Requires `pao_start_number` or `pao_text`.
      #
      # @return [String, nil]
      def sao_text = @hash["sao_text"]

      # Number of the Primary Addressable Object, or range start. Mandatory if `pao_text` is absent.
      #
      # @return [Integer, nil]
      def pao_start_number = @hash["pao_start_number"]

      # Suffix appended to `pao_start_number`. Requires `pao_start_number`.
      #
      # @return [String, nil]
      def pao_start_suffix = @hash["pao_start_suffix"]

      # End number of the PAO range. Requires `pao_start_number`.
      #
      # @return [Integer, nil]
      def pao_end_number = @hash["pao_end_number"]

      # Suffix appended to `pao_end_number`. Requires `pao_end_number`.
      #
      # @return [String, nil]
      def pao_end_suffix = @hash["pao_end_suffix"]

      # Building name or description for the Primary Addressable Object. Mandatory if
      # `pao_start_number` is absent.
      #
      # @return [String, nil]
      def pao_text = @hash["pao_text"]

      # Unique Street Reference Number linking this LPI to its Street record. Up to 8 digits.
      #
      # @return [String, nil]
      def usrn = @hash["usrn"]

      # Confidence of the LPI to Street linkage. `1` Matched manually to the nearest accessible
      # Street, `2` Matched spatially to the nearest USRN.
      #
      # @return [String, nil]
      def usrn_match_indicator = @hash["usrn_match_indicator"]

      # Third-level geographic area name such as island or property group.
      #
      # @return [String, nil]
      def area_name = @hash["area_name"]

      # Vertical position of the property (e.g. "GROUND FLOOR").
      #
      # @return [String, nil]
      def level = @hash["level"]

      # Whether the LPI corresponds to an entry in the official Street Name and Numbering register.
      # `Y` Official address, `N` Unofficial address.
      #
      # @return [String, nil]
      def official_flag = @hash["official_flag"]

      # Description of the street record type. `1` Official designated Street Name, `2` Street
      # Description, `3` Numbered Street, `4` Unofficial Street Description, `9` Description used
      # for LLPG Access.
      #
      # @return [Integer, nil]
      def street_record_type = @hash["street_record_type"]

      # Code identifying the Street Naming and Numbering Authority or Local Highway Authority
      # (DfT-allocated).
      #
      # @return [Integer, nil]
      def swa_org_ref_naming = @hash["swa_org_ref_naming"]

      # Current state of the street. `1` Under construction, `2` Open, `4` Permanently closed.
      #
      # @return [String, nil]
      def street_state = @hash["street_state"]

      # Date when the street achieved its current state.
      #
      # @return [String, nil]
      def street_state_date = @hash["street_state_date"]

      # Surface finish of the street. `1` Metalled, `2` Unmetalled, `3` Mixed.
      #
      # @return [String, nil]
      def street_surface = @hash["street_surface"]

      # Primary classification of the street record. `4` Pedestrian way or footpath, `6` Cycletrack
      # or cycleway, `8` All vehicles, `9` Restricted byway, `10` Bridleway.
      #
      # @return [String, nil]
      def street_classification = @hash["street_classification"]

      # Date this street record or version was inserted into the database.
      #
      # @return [String, nil]
      def street_start_date = @hash["street_start_date"]

      # Date when any attribute of the street record was last changed.
      #
      # @return [String, nil]
      def street_last_update_date = @hash["street_last_update_date"]

      # Date the street record was entered into the Local Authority database.
      #
      # @return [String, nil]
      def street_record_entry_date = @hash["street_record_entry_date"]

      # X coordinate (BNG) for the street start point.
      #
      # @return [Float, nil]
      def street_start_x = @hash["street_start_x"]

      # Y coordinate (BNG) for the street start point.
      #
      # @return [Float, nil]
      def street_start_y = @hash["street_start_y"]

      # Latitude (ETRS89) for the street start point.
      #
      # @return [Float, nil]
      def street_start_lat = @hash["street_start_lat"]

      # Longitude (ETRS89) for the street start point.
      #
      # @return [Float, nil]
      def street_start_long = @hash["street_start_long"]

      # X coordinate (BNG) for the street end point.
      #
      # @return [Float, nil]
      def street_end_x = @hash["street_end_x"]

      # Y coordinate (BNG) for the street end point.
      #
      # @return [Float, nil]
      def street_end_y = @hash["street_end_y"]

      # Latitude (ETRS89) for the street end point.
      #
      # @return [Float, nil]
      def street_end_lat = @hash["street_end_lat"]

      # Longitude (ETRS89) for the street end point.
      #
      # @return [Float, nil]
      def street_end_long = @hash["street_end_long"]

      # Accuracy of street-coordinate data capture, in metres.
      #
      # @return [Integer, nil]
      def street_tolerance = @hash["street_tolerance"]

      # Street name, description or street number.
      #
      # @return [String, nil]
      def street_description = @hash["street_description"]

      # Geographical area within a town.
      #
      # @return [String, nil]
      def street_locality = @hash["street_locality"]

      # Name of the town. Required for Street Record Types `1` and `2`; optional for types `3`, `4`
      # and `9`.
      #
      # @return [String, nil]
      def street_town = @hash["street_town"]

      # Local Highway Authority name (administrative area / county / unitary authority). Field name
      # spelling preserved verbatim from OS (`ADMINSTRATIVE_AREA`).
      #
      # @return [String, nil]
      def adminstrative_area = @hash["adminstrative_area"]

      # Language of the street descriptor. `ENG` English, `CYM` Welsh, `GAE` Gaelic (Scottish),
      # `BIL` Bilingual.
      #
      # @return [String, nil]
      def sd_language = @hash["sd_language"]

      # Date the street descriptor record was first created in the database.
      #
      # @return [String, nil]
      def sd_start_date = @hash["sd_start_date"]

      # Date the street descriptor record ceased to exist.
      #
      # @return [String, nil]
      def sd_end_date = @hash["sd_end_date"]

      # Date of the most recent attribute change on the street descriptor record.
      #
      # @return [String, nil]
      def sd_last_update_date = @hash["sd_last_update_date"]

      # Date the street descriptor record was entered into the Local Authority database.
      #
      # @return [String, nil]
      def sd_entry_date = @hash["sd_entry_date"]

      # OS MasterMap Topography Layer TOID (cross-reference source `7666MT`) linked to the UPRN.
      #
      # @return [String, nil]
      def toid = @hash["toid"]

      # OS MasterMap Address Layer 2 TOID (cross-reference source `7666MA`) linked to the UPRN.
      #
      # @return [String, nil]
      def toid_address = @hash["toid_address"]

      # OS MasterMap Highways TOID (cross-reference source `7666MI`) linked to the UPRN.
      #
      # @return [String, nil]
      def toid_highways = @hash["toid_highways"]

      # Centrally created Valuation Office Agency council tax reference (cross-reference source
      # `7666VC`) linked to the UPRN.
      #
      # @return [String, nil]
      def council_tax_ref = @hash["council_tax_ref"]

      # Centrally created Valuation Office Agency non-domestic rates reference (cross-reference
      # source `7666VN`) linked to the UPRN.
      #
      # @return [String, nil]
      def ndr_ref = @hash["ndr_ref"]

      # Office for National Statistics ward code (cross-reference source `7666OW`) linked to the
      # UPRN.
      #
      # @return [String, nil]
      def ons_ward_code = @hash["ons_ward_code"]

      # Office for National Statistics parish code (cross-reference source `7666OP`) linked to the
      # UPRN.
      #
      # @return [String, nil]
      def ons_parish_code = @hash["ons_parish_code"]

      # Stable identifier for the record, `abp_` prefixed to the UPRN. Accepted by the resolve
      # endpoints.
      #
      # @return [String]
      def id = @hash["id"]

      # Dataset this record belongs to.
      #
      # @return [String]
      def dataset = @hash["dataset"]

      # ISO 3166-1 alpha-3 code for the country covered by the dataset. Always `GBR` - use `country`
      # for the England / Wales / Scotland split.
      #
      # @return [String]
      def country_iso = @hash["country_iso"]

      # Single-line address used for autocomplete suggestions: the address line components, then the
      # post town, then the outward half of the postcode, comma separated. Repeated components are
      # collapsed.
      #
      # @return [String]
      def suggestion_line = @hash["suggestion_line"]
    end
  end
end
