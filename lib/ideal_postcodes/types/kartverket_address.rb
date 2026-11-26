# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # Norway Kartverket Address
    #
    # An address from Matrikkelen, Norway's official cadastre and address register, published by
    # Kartverket (the Norwegian Mapping Authority).
    #
    # Covers Norway (`NOR`) and Svalbard and Jan Mayen (`SJM`). Records come from the cadastre
    # address, apartment level and road address files, so the fields available depend on which file
    # the address came from. Any field which is not present is returned as an empty string `""`.
    class KartverketAddress < Model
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

      # First address line. `adressetilleggsnavn` where present, otherwise the official address text
      # without it.
      #
      # @return [String]
      def line_1 = @hash["line_1"]

      # Second address line. The official address text without `adressetilleggsnavn`, where line 1
      # carries that name.
      #
      # @return [String]
      def line_2 = @hash["line_2"]

      # Language represented by 2 letter ISO Code (639-1)
      #
      # @return [String]
      def language = @hash["language"]

      # Number uniquely identifying the address within its street or farm. `nummer` and `bokstav`
      # for a vegadresse, otherwise the cadastral `gardsnummer`/`bruksnummer`. Any
      # `bruksenhetsnummer_tekst` is appended after a hyphen.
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

      # Local identifier assigned by the data supplier.
      #
      # @return [String]
      def lokal_id = @hash["lokal_id"]

      # Kommune (municipality) number.
      #
      # @return [String]
      def kommunenummer = @hash["kommunenummer"]

      # Kommune (municipality) name.
      #
      # @return [String]
      def kommunenavn = @hash["kommunenavn"]

      # `vegadresse` = street address, `matrikkeladresse` = land registry address
      #
      # @return [String]
      def adressetype = @hash["adressetype"]

      # A local place name used in a road address.
      #
      # @return [String]
      def adressetilleggsnavn = @hash["adressetilleggsnavn"]

      # Code for adressetilleggsnavn origin.
      #
      # @return [String]
      def adressetilleggsnavn_kilde = @hash["adressetilleggsnavn_kilde"]

      # @return [String, Integer]
      def adressekode = @hash["adressekode"]

      # Name of street, road, path, place or area entered in the land register.
      #
      # @return [String]
      def adressenavn = @hash["adressenavn"]

      # @return [String, Integer]
      def nummer = @hash["nummer"]

      # A subsequent letter that may be used in addition to a number.
      #
      # @return [String]
      def bokstav = @hash["bokstav"]

      # The number of a farm unit in the land register, unique within each municipality.
      #
      # @return [Integer]
      def gardsnummer = @hash["gardsnummer"]

      # A unique identification number automatically assigned to each individual unit within a farm.
      #
      # @return [Integer]
      def bruksnummer = @hash["bruksnummer"]

      # @return [String, Integer]
      def festenummer = @hash["festenummer"]

      # @return [String, Integer]
      def seksjonsnummer = @hash["seksjonsnummer"]

      # @return [String, Integer]
      def undernummer = @hash["undernummer"]

      # Official address text without bruksenhetsnummer, unique within a kommune.
      #
      # @return [String]
      def adresse_tekst = @hash["adresse_tekst"]

      # Official address text without bruksenhetsnummer and adressetilleggsnavn, unique within a
      # kommune.
      #
      # @return [String]
      def adresse_tekst_uten_adressetilleggsnavn = @hash["adresse_tekst_uten_adressetilleggsnavn"]

      # Local identifier for a unit within a building.
      #
      # @return [String]
      def bruksenhet_id = @hash["bruksenhet_id"]

      # Unit number, e.g. an apartment in a multi-dwelling building.
      #
      # @return [String]
      def bruksenhetsnummer_tekst = @hash["bruksenhetsnummer_tekst"]

      # Official address text with bruksenhetsnummer, unique within a kommune.
      #
      # @return [String]
      def offisiell_adresse_tekst = @hash["offisiell_adresse_tekst"]

      # Official address text with bruksenhetsnummer and without adressetilleggsnavn, unique within
      # a kommune.
      #
      # @return [String]
      def offisiell_adresse_tekst_uten_adressetilleggsnavn
        @hash["offisiell_adresse_tekst_uten_adressetilleggsnavn"]
      end

      # EPSG code of the coordinate reference system used by `nord` and `oest`. `25833` = EUREF89
      # UTM zone 33.
      #
      # @return [Integer]
      def epsg_kode = @hash["epsg_kode"]

      # Northward (northing) coordinate of address, in the coordinate reference system given by
      # `epsg_kode`.
      #
      # @return [String]
      def nord = @hash["nord"]

      # Eastward (easting) coordinate of address, in the coordinate reference system given by
      # `epsg_kode`.
      #
      # @return [String]
      def oest = @hash["oest"]

      # Postal code.
      #
      # @return [String]
      def postnummer = @hash["postnummer"]

      # Name of postal town according to Posten.
      #
      # @return [String]
      def poststed = @hash["poststed"]

      # Identifier consisting of 8 digits, where the first four are the kommunenummer, the next two
      # are the delområdenummer and the last two indicate the grunnkrets.
      #
      # @return [String]
      def grunnkretsnummer = @hash["grunnkretsnummer"]

      # Official grunnkrets name from Statistics Norway (SSB).
      #
      # @return [String]
      def grunnkretsnavn = @hash["grunnkretsnavn"]

      # Unique 8 digit identifier of a parish.
      #
      # @return [String]
      def soknenummer = @hash["soknenummer"]

      # Parish name.
      #
      # @return [String]
      def soknenavn = @hash["soknenavn"]

      # Unique identifier of organisation in the Brønnøysund Register.
      #
      # @return [String]
      def organisasjonsnummer = @hash["organisasjonsnummer"]

      # 4 digit code for tettsted (urban settlement).
      #
      # @return [String]
      def tettstednummer = @hash["tettstednummer"]

      # Name of tettsted (urban settlement).
      #
      # @return [String]
      def tettstednavn = @hash["tettstednavn"]

      # @return [String, Integer]
      def valgkretsnummer = @hash["valgkretsnummer"]

      # Name of constituency.
      #
      # @return [String]
      def valgkretsnavn = @hash["valgkretsnavn"]

      # Date of last change to the object data.
      #
      # @return [String]
      def oppdateringsdato = @hash["oppdateringsdato"]

      # Date of extraction from database.
      #
      # @return [String]
      def datauttaksdato = @hash["datauttaksdato"]

      # Address local identifier assigned by the data supplier.
      #
      # @return [String]
      def adresse_id = @hash["adresse_id"]

      # Address identifier realised as UUID managed by the cadastral system.
      #
      # @return [String]
      def uuid_adresse = @hash["uuid_adresse"]

      # Unit of usage identifier realised as UUID managed by the cadastral system.
      #
      # @return [String]
      def uuid_bruksenhet = @hash["uuid_bruksenhet"]

      # Local identifier for means of access to a property.
      #
      # @return [String]
      def atkomst_id = @hash["atkomst_id"]

      # Identifier of the means of access to a property realised as UUID in the cadastral system.
      #
      # @return [String]
      def uuid_atkomst = @hash["uuid_atkomst"]

      # Northward coordinate of the means of access to a property.
      #
      # @return [String]
      def atkomst_nord = @hash["atkomst_nord"]

      # Eastward coordinate of the means of access to a property.
      #
      # @return [String]
      def atkomst_oest = @hash["atkomst_oest"]

      # Local identifier for means of access to a property in summer.
      #
      # @return [String]
      def sommeratkomst_id = @hash["sommeratkomst_id"]

      # Identifier of the means of access to a property in summer realised as UUID in the cadastral
      # system.
      #
      # @return [String]
      def uuid_sommeratkomst = @hash["uuid_sommeratkomst"]

      # Northward coordinate of the means of access to a property in summer.
      #
      # @return [String]
      def sommeratkomst_nord = @hash["sommeratkomst_nord"]

      # Eastward coordinate of the means of access to a property in summer.
      #
      # @return [String]
      def sommeratkomst_oest = @hash["sommeratkomst_oest"]

      # Local identifier for means of access to a property in winter.
      #
      # @return [String]
      def vinteratkomst_id = @hash["vinteratkomst_id"]

      # Identifier of the means of access to a property in winter realised as UUID in the cadastral
      # system.
      #
      # @return [String]
      def uuid_vinteratkomst = @hash["uuid_vinteratkomst"]

      # Northward coordinate of the means of access to a property in winter.
      #
      # @return [String]
      def vinteratkomst_nord = @hash["vinteratkomst_nord"]

      # Eastward coordinate of the means of access to a property in winter.
      #
      # @return [String]
      def vinteratkomst_oest = @hash["vinteratkomst_oest"]

      # Name of county. Derived from `kommunenummer`.
      #
      # @return [String]
      def fylke = @hash["fylke"]

      # Name of region. Derived from `fylke`.
      #
      # @return [String]
      def landsdel = @hash["landsdel"]
    end
  end
end
