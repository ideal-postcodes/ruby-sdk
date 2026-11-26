# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # URLs
    class UkAddressSuggestionUrls < Model
      # URL to retrieve the entire details for a given address suggestion by the UDPRN
      #
      # @return [String]
      def udprn = @hash["udprn"]

      # Optionally returned field, to retrieve the entire details for a suggested Multiple Residence
      # household
      #
      # @return [String, nil]
      def umprn = @hash["umprn"]
    end
  end
end
