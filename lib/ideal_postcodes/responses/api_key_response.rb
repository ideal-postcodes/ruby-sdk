# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Responses
    # API Key Response
    class ApiKeyResponse < Model
      # Key
      #
      # @return [Types::ApiKey]
      def result = read("result") { |v| Types::ApiKey.from_hash(v) }

      # @return [String]
      def message = @hash["message"]

      # @return [Integer]
      def code = @hash["code"]
    end
  end
end
