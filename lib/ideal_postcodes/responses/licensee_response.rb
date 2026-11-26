# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Responses
    # Licensee Response
    class LicenseeResponse < Model
      # Licensee
      #
      # @return [Types::Licensee]
      def result = read("result") { |v| Types::Licensee.from_hash(v) }

      # @return [Integer]
      def code = @hash["code"]

      # @return [String]
      def message = @hash["message"]
    end
  end
end
