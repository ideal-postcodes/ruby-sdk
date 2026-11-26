# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # ConfigsResponseResult
    #
    # List of configurations
    class ConfigsResult < Model
      # @return [Array<Types::Config>]
      def configs = read("configs") { |v| v.map { |item| Types::Config.from_hash(item) } }
    end
  end
end
