# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Responses
    # Licensee List Response
    class LicenseesResponse < Model
      # List of licensees
      #
      # @return [Types::LicenseesResult]
      def result = read("result") { |v| Types::LicenseesResult.from_hash(v) }

      # @return [String]
      def message = @hash["message"]

      # @return [Integer]
      def code = @hash["code"]
    end
  end
end
