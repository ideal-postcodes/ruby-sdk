# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # Carrier Object
    class Carrier < Model
      # The [Mobile Country Code](https://en.wikipedia.org/wiki/Mobile_country_code) for the
      # carrier.
      #
      # @return [String, nil]
      def network_code = @hash["network_code"]

      # The full name of the carrier that number is associated with.
      #
      # @return [String, nil]
      def name = @hash["name"]

      # Country that number is associated with. In ISO 3166-1 alpha-2 format.
      #
      # @return [String, nil]
      def country = @hash["country"]

      # Type of network that number is associated with.
      #
      # @return [String, nil]
      def network_type = @hash["network_type"]
    end
  end
end
