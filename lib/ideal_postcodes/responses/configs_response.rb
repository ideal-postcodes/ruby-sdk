# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Responses
    # Config List Response
    class ConfigsResponse < Model
      # List of configurations
      #
      # @return [Types::ConfigsResult]
      def result = read("result") { |v| Types::ConfigsResult.from_hash(v) }

      # @return [String]
      def message = @hash["message"]

      # @return [Integer]
      def code = @hash["code"]
    end
  end
end
