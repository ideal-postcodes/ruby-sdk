# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # Phone Number Object
    class PhoneNumber < Model
      # `true`: the number is a valid phone number, described by the other fields
      #
      # @return [Boolean]
      def valid = @hash["valid"]

      # Phone number formatted to local standard
      #
      # @return [String]
      def national_format = @hash["national_format"]

      # Phone number formatted to international standard
      #
      # @return [String]
      def international_format = @hash["international_format"]

      # Country code in 3-letter ISO format
      #
      # @return [String]
      def iso_country = @hash["iso_country"]

      # Country code in 2-letter ISO format
      #
      # @return [String]
      def iso_country_2 = @hash["iso_country_2"]

      # Full country name
      #
      # @return [String]
      def country = @hash["country"]

      # Representation of current phone carrier information like network code, name, country,
      # network type
      #
      # @return [Types::Carrier, nil]
      def current_carrier = read("current_carrier") { |v| Types::Carrier.from_hash(v) }

      # Representation of original phone carrier information like network code, name, country,
      # network type
      #
      # @return [Types::Carrier, nil]
      def original_carrier = read("original_carrier") { |v| Types::Carrier.from_hash(v) }
    end
  end
end
