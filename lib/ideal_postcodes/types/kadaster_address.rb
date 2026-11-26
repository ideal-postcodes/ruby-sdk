# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # Netherlands Kadaster Address
    #
    # A Netherlands address as recorded in the Kadaster BAG (Basisregistratie Adressen en Gebouwen),
    # the Dutch national register of addresses and buildings.
    #
    # Fields are grouped by the BAG object they originate from: the verblijfsobject (unprefixed) and
    # the related `nummeraanduidingen_`, `pand_`, `openbare_ruimte_` and `woonplaats_` objects.
    class KadasterAddress < Model
      # Globally unique internally generated identifier for an address
      #
      # @return [String]
      def id = @hash["id"]

      # Dataset the address originates from.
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

      # First address line: street name followed by house number.
      #
      # @return [String]
      def line_1 = @hash["line_1"]

      # Language represented by 2 letter ISO Code (639-1)
      #
      # @return [String]
      def language = @hash["language"]

      # House number, uniquely identifying the address along the specified street. Combines
      # huisnummer, huisletter and huisnummertoevoeging.
      #
      # @return [String]
      def address = @hash["address"]

      # The unique identifier of a BAG verblijfsobject.
      #
      # @return [String]
      def identificatie = @hash["identificatie"]

      # The latitude of the address or postcode (WGS84).
      #
      # @return [String, Float]
      def latitude = @hash["latitude"]

      # The longitude of the address or postcode (WGS84).
      #
      # @return [String, Float]
      def longitude = @hash["longitude"]

      # The purpose of use of the verblijfsobject. E.g. `woonfunctie` (residential),
      # `kantoorfunctie` (office), `winkelfunctie` (retail).
      #
      # @return [String]
      def gebruiksdoel = @hash["gebruiksdoel"]

      # The floor area of the verblijfsobject in square metres.
      #
      # @return [Integer]
      def oppervlakte = @hash["oppervlakte"]

      # Verblijfsobject status. E.g. `Verblijfsobject in gebruik` (in use).
      #
      # @return [String]
      def status = @hash["status"]

      # Indicates that a verblijfsobject has been included in the registry as a result of an
      # observation, without there being a regular source document for this inclusion at the time of
      # registration.
      #
      # @return [Boolean]
      def geconstateerd = @hash["geconstateerd"]

      # Date on which the verblijfsobject source document was created.
      #
      # @return [String]
      def documentdatum = @hash["documentdatum"]

      # The unique identifier of the verblijfsobject source document.
      #
      # @return [String]
      def documentnummer = @hash["documentnummer"]

      # @return [String, Integer]
      def voorkomenidentificatie = @hash["voorkomenidentificatie"]

      # The time at which a version of a verblijfsobject is valid in reality in accordance with the
      # effective date in the source document. ISO 8601 timestamp.
      #
      # @return [String]
      def begin_geldigheid = @hash["begin_geldigheid"]

      # The time at which a version of a verblijfsobject is no longer valid in reality. ISO 8601
      # timestamp.
      #
      # @return [String]
      def eind_geldigheid = @hash["eind_geldigheid"]

      # The time at which a version of a verblijfsobject is registered by the bronhouder. ISO 8601
      # timestamp.
      #
      # @return [String]
      def tijdstip_registratie = @hash["tijdstip_registratie"]

      # The time at which a version of a verblijfsobject is no longer valid according to the
      # bronhouder. ISO 8601 timestamp.
      #
      # @return [String]
      def eind_registratie = @hash["eind_registratie"]

      # The time at which a version of a verblijfsobject is registered in the Landelijke Voorziening
      # BAG. ISO 8601 timestamp.
      #
      # @return [String]
      def tijdstip_registratie_lv = @hash["tijdstip_registratie_lv"]

      # The time at which a version of a verblijfsobject is no longer valid in the Landelijke
      # Voorziening BAG. ISO 8601 timestamp.
      #
      # @return [String]
      def tijdstip_eind_registratie_lv = @hash["tijdstip_eind_registratie_lv"]

      # The unique identifier of a BAG nummeraanduidingen object.
      #
      # @return [String]
      def nummeraanduidingen_identificatie = @hash["nummeraanduidingen_identificatie"]

      # The house number assigned to a nummeraanduiding object by or on behalf of the municipal
      # council.
      #
      # @return [String]
      def nummeraanduidingen_huisnummer = @hash["nummeraanduidingen_huisnummer"]

      # A further addition to a house number, or to a combination of house number and house letter,
      # granted by or on behalf of the municipal council with regard to a nummeraanduiding object.
      #
      # @return [String]
      def nummeraanduidingen_huisnummertoevoeging = @hash["nummeraanduidingen_huisnummertoevoeging"]

      # An addition to a house number in the form of an alphanumeric character assigned by or on
      # behalf of the municipal council with regard to a nummeraanduiding object.
      #
      # @return [String]
      def nummeraanduidingen_huisletter = @hash["nummeraanduidingen_huisletter"]

      # A code determined by PostNL associated with a specific combination of a street name and a
      # house number. Normalised to `1234 AB`.
      #
      # @return [String]
      def nummeraanduidingen_postcode = @hash["nummeraanduidingen_postcode"]

      # The nature of the nummeraanduiding object. Currently always `Verblijfsobject`.
      #
      # @return [String]
      def nummeraanduidingen_type_adresseerbaar_object
        @hash["nummeraanduidingen_type_adresseerbaar_object"]
      end

      # The status of the nummeraanduiding object. E.g. `Naamgeving uitgegeven` (name issued),
      # `Naamgeving ingetrokken` (name withdrawn).
      #
      # @return [String]
      def nummeraanduidingen_status = @hash["nummeraanduidingen_status"]

      # Indicates that a nummeraanduidingen object has been included in the registry as a result of
      # an observation, without there being a regular source document for this inclusion at the time
      # of registration.
      #
      # @return [Boolean]
      def nummeraanduidingen_geconstateerd = @hash["nummeraanduidingen_geconstateerd"]

      # Date on which the nummeraanduidingen object source document was created. ISO 8601 timestamp.
      #
      # @return [String]
      def nummeraanduidingen_documentdatum = @hash["nummeraanduidingen_documentdatum"]

      # The unique identifier of the nummeraanduidingen object source document.
      #
      # @return [String]
      def nummeraanduidingen_documentnummer = @hash["nummeraanduidingen_documentnummer"]

      # @return [String, Integer]
      def nummeraanduidingen_voorkomenidentificatie
        @hash["nummeraanduidingen_voorkomenidentificatie"]
      end

      # The time at which a version of a nummeraanduidingen object is valid in reality in accordance
      # with the effective date in the source document. ISO 8601 timestamp.
      #
      # @return [String]
      def nummeraanduidingen_begin_geldigheid = @hash["nummeraanduidingen_begin_geldigheid"]

      # The time at which a version of a nummeraanduidingen object is no longer valid in reality.
      # ISO 8601 timestamp.
      #
      # @return [String]
      def nummeraanduidingen_eind_geldigheid = @hash["nummeraanduidingen_eind_geldigheid"]

      # The time at which a version of a nummeraanduidingen object is registered by the bronhouder.
      # ISO 8601 timestamp.
      #
      # @return [String]
      def nummeraanduidingen_tijdstip_registratie = @hash["nummeraanduidingen_tijdstip_registratie"]

      # The time at which a version of a nummeraanduidingen object is no longer valid according to
      # the bronhouder. ISO 8601 timestamp.
      #
      # @return [String]
      def nummeraanduidingen_eind_registratie = @hash["nummeraanduidingen_eind_registratie"]

      # The time at which a version of a nummeraanduidingen object is registered in the Landelijke
      # Voorziening BAG. ISO 8601 timestamp.
      #
      # @return [String]
      def nummeraanduidingen_tijdstip_registratie_lv
        @hash["nummeraanduidingen_tijdstip_registratie_lv"]
      end

      # The time at which a version of a nummeraanduidingen object is no longer valid in the
      # Landelijke Voorziening BAG. ISO 8601 timestamp.
      #
      # @return [String]
      def nummeraanduidingen_tijdstip_eind_registratie_lv
        @hash["nummeraanduidingen_tijdstip_eind_registratie_lv"]
      end

      # The unique identifier of a BAG pand object.
      #
      # @return [String]
      def pand_identificatie = @hash["pand_identificatie"]

      # @return [String, Integer]
      def pand_oorspronkelijk_bouwjaar = @hash["pand_oorspronkelijk_bouwjaar"]

      # The status of the pand object. E.g. `Pand in gebruik` (building in use).
      #
      # @return [String]
      def pand_status = @hash["pand_status"]

      # Indicates that a pand object has been included in the registry as a result of an
      # observation, without there being a regular source document for this inclusion at the time of
      # registration.
      #
      # @return [Boolean]
      def pand_geconstateerd = @hash["pand_geconstateerd"]

      # Date on which the pand object source document was created. ISO 8601 timestamp.
      #
      # @return [String]
      def pand_documentdatum = @hash["pand_documentdatum"]

      # The unique identifier of the pand object source document.
      #
      # @return [String]
      def pand_documentnummer = @hash["pand_documentnummer"]

      # @return [String, Integer]
      def pand_voorkomenidentificatie = @hash["pand_voorkomenidentificatie"]

      # The time at which a version of a pand object is valid in reality in accordance with the
      # effective date in the source document. ISO 8601 timestamp.
      #
      # @return [String]
      def pand_begin_geldigheid = @hash["pand_begin_geldigheid"]

      # The time at which a version of a pand object is no longer valid in reality. ISO 8601
      # timestamp.
      #
      # @return [String]
      def pand_eind_geldigheid = @hash["pand_eind_geldigheid"]

      # The time at which a version of a pand object is registered by the bronhouder. ISO 8601
      # timestamp.
      #
      # @return [String]
      def pand_tijdstip_registratie = @hash["pand_tijdstip_registratie"]

      # The time at which a version of a pand object is no longer valid according to the bronhouder.
      # ISO 8601 timestamp.
      #
      # @return [String]
      def pand_eind_registratie = @hash["pand_eind_registratie"]

      # The time at which a version of a pand object is registered in the Landelijke Voorziening
      # BAG. ISO 8601 timestamp.
      #
      # @return [String]
      def pand_tijdstip_registratie_lv = @hash["pand_tijdstip_registratie_lv"]

      # The time at which a version of a pand object is no longer valid in the Landelijke
      # Voorziening BAG. ISO 8601 timestamp.
      #
      # @return [String]
      def pand_tijdstip_eind_registratie_lv = @hash["pand_tijdstip_eind_registratie_lv"]

      # The unique identifier of a BAG openbare ruimte object.
      #
      # @return [String]
      def openbare_ruimte_identificatie = @hash["openbare_ruimte_identificatie"]

      # The name assigned to an openbare ruimte object by or on behalf of the municipal council.
      # Usually the street name.
      #
      # @return [String]
      def openbare_ruimte_naam = @hash["openbare_ruimte_naam"]

      # The nature of the openbare ruimte object. E.g. `Weg` (road), `Water`, `Spoorbaan` (railway).
      #
      # @return [String]
      def openbare_ruimte_type = @hash["openbare_ruimte_type"]

      # The status of the openbare ruimte object. E.g. `Naamgeving uitgegeven` (name issued).
      #
      # @return [String]
      def openbare_ruimte_status = @hash["openbare_ruimte_status"]

      # Indicates that an openbare ruimte object has been included in the registry as a result of an
      # observation, without there being a regular source document for this inclusion at the time of
      # registration.
      #
      # @return [Boolean]
      def openbare_ruimte_geconstateerd = @hash["openbare_ruimte_geconstateerd"]

      # Date on which the openbare ruimte object source document was created. ISO 8601 timestamp.
      #
      # @return [String]
      def openbare_ruimte_documentdatum = @hash["openbare_ruimte_documentdatum"]

      # The unique identifier of the openbare ruimte object source document.
      #
      # @return [String]
      def openbare_ruimte_documentnummer = @hash["openbare_ruimte_documentnummer"]

      # @return [String, Integer]
      def openbare_ruimte_voorkomenidentificatie = @hash["openbare_ruimte_voorkomenidentificatie"]

      # The time at which a version of an openbare ruimte object is valid in reality in accordance
      # with the effective date in the source document. ISO 8601 timestamp.
      #
      # @return [String]
      def openbare_ruimte_begin_geldigheid = @hash["openbare_ruimte_begin_geldigheid"]

      # The time at which a version of an openbare ruimte object is no longer valid in reality. ISO
      # 8601 timestamp.
      #
      # @return [String]
      def openbare_ruimte_eind_geldigheid = @hash["openbare_ruimte_eind_geldigheid"]

      # The time at which a version of an openbare ruimte object is registered by the bronhouder.
      # ISO 8601 timestamp.
      #
      # @return [String]
      def openbare_ruimte_tijdstip_registratie = @hash["openbare_ruimte_tijdstip_registratie"]

      # The time at which a version of an openbare ruimte object is no longer valid according to the
      # bronhouder. ISO 8601 timestamp.
      #
      # @return [String]
      def openbare_ruimte_eind_registratie = @hash["openbare_ruimte_eind_registratie"]

      # The time at which a version of an openbare ruimte object is registered in the Landelijke
      # Voorziening BAG. ISO 8601 timestamp.
      #
      # @return [String]
      def openbare_ruimte_tijdstip_registratie_lv = @hash["openbare_ruimte_tijdstip_registratie_lv"]

      # The time at which a version of an openbare ruimte object is no longer valid in the
      # Landelijke Voorziening BAG. ISO 8601 timestamp.
      #
      # @return [String]
      def openbare_ruimte_tijdstip_eind_registratie_lv
        @hash["openbare_ruimte_tijdstip_eind_registratie_lv"]
      end

      # An abbreviated name assigned to an openbare ruimte object if its name is longer than 24
      # characters.
      #
      # @return [String]
      def openbare_ruimte_verkorte_naam = @hash["openbare_ruimte_verkorte_naam"]

      # The unique identifier of a BAG woonplaats object.
      #
      # @return [String]
      def woonplaats_identificatie = @hash["woonplaats_identificatie"]

      # The name assigned to a woonplaats object by or on behalf of the municipal council. The town
      # or city name.
      #
      # @return [String]
      def woonplaats_naam = @hash["woonplaats_naam"]

      # The status of the woonplaats object. E.g. `Woonplaats aangewezen` (place of residence
      # designated).
      #
      # @return [String]
      def woonplaats_status = @hash["woonplaats_status"]

      # Indicates that a woonplaats object has been included in the registry as a result of an
      # observation, without there being a regular source document for this inclusion at the time of
      # registration.
      #
      # @return [Boolean]
      def woonplaats_geconstateerd = @hash["woonplaats_geconstateerd"]

      # Date on which the woonplaats object source document was created. ISO 8601 timestamp.
      #
      # @return [String]
      def woonplaats_documentdatum = @hash["woonplaats_documentdatum"]

      # The unique identifier of the woonplaats object source document.
      #
      # @return [String]
      def woonplaats_documentnummer = @hash["woonplaats_documentnummer"]

      # @return [String, Integer]
      def woonplaats_voorkomenidentificatie = @hash["woonplaats_voorkomenidentificatie"]

      # The time at which a version of a woonplaats object is valid in reality in accordance with
      # the effective date in the source document. ISO 8601 timestamp.
      #
      # @return [String]
      def woonplaats_begin_geldigheid = @hash["woonplaats_begin_geldigheid"]

      # The time at which a version of a woonplaats object is no longer valid in reality. ISO 8601
      # timestamp.
      #
      # @return [String]
      def woonplaats_eind_geldigheid = @hash["woonplaats_eind_geldigheid"]

      # The time at which a version of a woonplaats object is registered by the bronhouder. ISO 8601
      # timestamp.
      #
      # @return [String]
      def woonplaats_tijdstip_registratie = @hash["woonplaats_tijdstip_registratie"]

      # The time at which a version of a woonplaats object is no longer valid according to the
      # bronhouder. ISO 8601 timestamp.
      #
      # @return [String]
      def woonplaats_eind_registratie = @hash["woonplaats_eind_registratie"]

      # The time at which a version of a woonplaats object is registered in the Landelijke
      # Voorziening BAG. ISO 8601 timestamp.
      #
      # @return [String]
      def woonplaats_tijdstip_registratie_lv = @hash["woonplaats_tijdstip_registratie_lv"]

      # The time at which a version of a woonplaats object is no longer valid in the Landelijke
      # Voorziening BAG. ISO 8601 timestamp.
      #
      # @return [String]
      def woonplaats_tijdstip_eind_registratie_lv = @hash["woonplaats_tijdstip_eind_registratie_lv"]

      # Province the address falls in, derived from the postcode.
      #
      # @return [String]
      def provincie = @hash["provincie"]
    end
  end
end
