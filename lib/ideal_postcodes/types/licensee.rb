# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # Licensee
    class Licensee < Model
      # An immutable ID provided for every licensee. Primarily used for paginated list requests.
      #
      # @return [String]
      def id = @hash["id"]

      # Uniquely identifies a licensee for a key.
      #
      # @return [String]
      def key = @hash["key"]

      # Timestamp for when the licensee was created
      #
      # @return [String]
      def createdAt = @hash["createdAt"]

      alias created_at createdAt

      # Licensee individual or organisation name
      #
      # @return [String]
      def name = @hash["name"]

      # Licensee's first, second and third line address as well as post town concatenated by commas
      #
      # @return [String]
      def address = @hash["address"]

      # Licensee's postcode
      #
      # @return [String]
      def postcode = @hash["postcode"]

      # A list of allowed URLs. An empty list disables the check.
      #
      # @return [Array<String>]
      def whitelist = read_list("whitelist")

      # @return [Types::LicenseeDailyUsage]
      def daily = read("daily") { |v| Types::LicenseeDailyUsage.from_hash(v) }
    end
  end
end
