# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # Invalid Phone Number Object
    class InvalidPhoneNumber < Model
      # `false`: the number cannot be parsed or is not a valid phone number. Every other field is
      # null
      #
      # @return [Boolean]
      def valid = @hash["valid"]

      # Phone number formatted to local standard
      #
      # @return [nil]
      def national_format = @hash["national_format"]

      # Phone number formatted to international standard
      #
      # @return [nil]
      def international_format = @hash["international_format"]

      # Country code in 3-letter ISO format
      #
      # @return [nil]
      def iso_country = @hash["iso_country"]

      # Country code in 2-letter ISO format
      #
      # @return [nil]
      def iso_country_2 = @hash["iso_country_2"]

      # Full country name
      #
      # @return [nil]
      def country = @hash["country"]

      # Representation of current phone carrier information like network code, name, country,
      # network type
      #
      # @return [nil]
      def current_carrier = @hash["current_carrier"]

      # Representation of original phone carrier information like network code, name, country,
      # network type
      #
      # @return [nil]
      def original_carrier = @hash["original_carrier"]
    end
  end
end
