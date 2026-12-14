# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # AvailableContext
    class AvailableContext < Model
      # 3-letter ISO code
      #
      # @return [String]
      def iso_3 = @hash["iso_3"]

      # 2-letter ISO code
      #
      # @return [String]
      def iso_2 = @hash["iso_2"]

      # Country descriptor to show in an address autocomplete widget
      #
      # @return [String]
      def description = @hash["description"]

      # Emoji text icon
      #
      # @return [String]
      def emoji = @hash["emoji"]

      # Indicates availability of reverse geolocation search
      #
      # @return [Boolean]
      def rgeo = @hash["rgeo"]
    end
  end
end
