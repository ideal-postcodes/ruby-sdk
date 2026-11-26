# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # Config Object
    class Config < Model
      # Timestamp for when the config was last updated
      #
      # @return [String]
      def updatedAt = @hash["updatedAt"]

      alias updated_at updatedAt

      # Timestamp for when the config was created
      #
      # @return [String]
      def createdAt = @hash["createdAt"]

      alias created_at createdAt

      # A unique name to identify the configuration payload
      #
      # @return [String]
      def name = @hash["name"]

      # A serialised payload of up to `65536` characters
      #
      # @return [String]
      def payload = @hash["payload"]
    end
  end
end
