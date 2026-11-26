# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Responses
    # Key Usage Response
    class ApiKeyUsageResponse < Model
      # Key Usage
      #
      # @return [Types::KeyUsageResult]
      def result = read("result") { |v| Types::KeyUsageResult.from_hash(v) }

      # @return [Integer]
      def code = @hash["code"]

      # @return [String]
      def message = @hash["message"]
    end
  end
end
