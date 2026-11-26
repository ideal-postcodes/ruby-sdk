# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Responses
    # API Key Details Response
    class ApiKeyDetailsResponse < Model
      # API Key Details
      #
      # @return [Types::ApiKeyDetails]
      def result = read("result") { |v| Types::ApiKeyDetails.from_hash(v) }

      # @return [Integer]
      def code = @hash["code"]

      # @return [String]
      def message = @hash["message"]
    end
  end
end
