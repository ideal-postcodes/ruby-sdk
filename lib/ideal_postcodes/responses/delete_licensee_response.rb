# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Responses
    # Licensee Delete Response
    class DeleteLicenseeResponse < Model
      # @return [Types::DeletedLicensee]
      def result = read("result") { |v| Types::DeletedLicensee.from_hash(v) }

      # @return [Integer]
      def code = @hash["code"]

      # @return [String]
      def message = @hash["message"]
    end
  end
end
