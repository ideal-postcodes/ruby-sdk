# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # France BAN Address
    #
    # Address from France's Base Adresse Nationale (BAN), the official open national
    # address database published via Etalab.
    #
    # BAN reaches house-number level only (`numero` + street + commune) - it carries
    # no sub-premise (unit, floor, building) data.
    class BanAddress < Model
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

      # Language represented by 2 letter ISO Code (639-1)
      #
      # @return [String]
      def language = @hash["language"]

      # The house number of the address (`numero`), without any suffix.
      #
      # @return [String]
      def address = @hash["address"]

      # First address line (house number, suffix, and street name).
      #
      # @return [String, nil]
      def line_1 = @hash["line_1"]

      # Second address line (postcode and municipality name).
      #
      # @return [String, nil]
      def line_2 = @hash["line_2"]

      # The latitude of the address or postcode (WGS84).
      #
      # @return [String, Float]
      def latitude = @hash["latitude"]

      # The longitude of the address or postcode (WGS84).
      #
      # @return [String, Float]
      def longitude = @hash["longitude"]

      # FANTOIR street identifier
      #
      # @return [String, nil]
      def id_fantoir = @hash["id_fantoir"]

      # House number
      #
      # @return [Integer, nil]
      def numero = @hash["numero"]

      # House number suffix / répétition (`bis`, `ter`, `quater`, etc.)
      #
      # @return [String, nil]
      def rep = @hash["rep"]

      # Street name
      #
      # @return [String]
      def nom_voie = @hash["nom_voie"]

      # 5-digit postal code
      #
      # @return [String, nil]
      def code_postal = @hash["code_postal"]

      # INSEE commune code (2-digit département + 3-digit commune)
      #
      # @return [String]
      def code_insee = @hash["code_insee"]

      # Municipality name
      #
      # @return [String]
      def nom_commune = @hash["nom_commune"]

      # INSEE code of the pre-fusion commune (for merged municipalities)
      #
      # @return [String, nil]
      def code_insee_ancienne_commune = @hash["code_insee_ancienne_commune"]

      # Name of the pre-fusion commune (for merged municipalities)
      #
      # @return [String, nil]
      def nom_ancienne_commune = @hash["nom_ancienne_commune"]

      # Lambert 93 easting coordinate
      #
      # @return [String, nil]
      def x = @hash["x"]

      # Lambert 93 northing coordinate
      #
      # @return [String, nil]
      def y = @hash["y"]

      # Longitude (WGS84) as returned from source data
      #
      # @return [String, nil]
      def lon = @hash["lon"]

      # Latitude (WGS84) as returned from source data
      #
      # @return [String, nil]
      def lat = @hash["lat"]

      # Positional accuracy type (`entrée`, `bâtiment`, `parcelle`, `délivrance postale`, etc.)
      #
      # @return [String, nil]
      def type_position = @hash["type_position"]

      # Address alias
      #
      # @return [String, nil]
      def alias = @hash["alias"]

      # Lieu-dit (named place) label
      #
      # @return [String, nil]
      def nom_ld = @hash["nom_ld"]

      # Postal routing label
      #
      # @return [String, nil]
      def libelle_acheminement = @hash["libelle_acheminement"]

      # AFNOR-normalised street name
      #
      # @return [String, nil]
      def nom_afnor = @hash["nom_afnor"]

      # Source of position data (`commune`, `IGN`, etc.)
      #
      # @return [String, nil]
      def source_position = @hash["source_position"]

      # Source of street name data
      #
      # @return [String, nil]
      def source_nom_voie = @hash["source_nom_voie"]

      # Whether the municipality has certified this address
      #
      # @return [Boolean, nil]
      def certification_commune = @hash["certification_commune"]

      # Cadastral parcel reference(s)
      #
      # @return [String, nil]
      def cad_parcelles = @hash["cad_parcelles"]
    end
  end
end
