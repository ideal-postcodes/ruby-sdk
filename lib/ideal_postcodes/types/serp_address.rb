# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # Canada Post Validated Address
    #
    # A Canadian address matched against Canada Post address data, refreshed monthly.
    #
    # Conventions:
    #
    # - Returned only for a matched address. The record has no stable identifier.
    # - Values are upper case ASCII as Canada Post data spells them. Accents are not returned
    #   (`MONTREAL`), and French street types and directions come back in English form after the
    #   street name (`NOTRE-DAME ST E`).
    # - No field is null. A value not present is an empty string `""`.
    # - Validation corrects and assigns postal codes, but a matched address with a correct postal
    #   code can still carry the municipality as submitted.
    class SerpAddress < Model
      # Identifies the address as validated against Canada Post data
      #
      # @return [String]
      def dataset = @hash["dataset"]

      # Full country names (ISO 3166)
      #
      # @return [String]
      def country = @hash["country"]

      # 3-letter country code (ISO 3166-1)
      #
      # @return [String]
      def country_iso = @hash["country_iso"]

      # 2-letter country code (ISO 3166-1)
      #
      # @return [String]
      def country_iso_2 = @hash["country_iso_2"]

      # Standardised delivery address line: civic number and street (`100 QUEEN ST W`). A unit
      # number submitted on the first address line stays on this line.
      #
      # @return [String]
      def address_line = @hash["address_line"]

      # Standardised last line: municipality, province code and postal code (`TORONTO ON M5H 2N2`).
      #
      # @return [String]
      def last_line = @hash["last_line"]

      # Municipality.
      #
      # @return [String]
      def municipality = @hash["municipality"]

      # Two letter province or territory code (`ON`).
      #
      # @return [String]
      def province_code = @hash["province_code"]

      # Postal code, with a space between the forward sortation area and the local delivery unit
      # (`M5H 2N2`).
      #
      # @return [String]
      def postal_code = @hash["postal_code"]

      # Civic number.
      #
      # @return [String]
      def civic_number = @hash["civic_number"]

      # Unit or suite number.
      #
      # @return [String]
      def unit_number = @hash["unit_number"]

      # Street name.
      #
      # @return [String]
      def street_name = @hash["street_name"]

      # Street type (`ST`, `AVE`).
      #
      # @return [String]
      def street_type = @hash["street_type"]

      # Street direction following the street name (`W`).
      #
      # @return [String]
      def street_direction = @hash["street_direction"]

      # What validation changed or added. Empty array `[]` when nothing changed.
      #
      # @return [Array<String>]
      def codes = read_list("codes")
    end
  end
end
