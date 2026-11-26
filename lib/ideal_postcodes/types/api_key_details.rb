# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # API Key Details
    class ApiKeyDetails < Model
      # A name for the key
      #
      # @return [String]
      def name = @hash["name"]

      # A list of available contexts for a key
      #
      # @return [Array<Types::AvailableContext>]
      def contexts
        read("contexts") { |v| v.map { |item| Types::AvailableContext.from_hash(item) } }
      end

      # @return [Integer]
      def lookups_remaining = @hash["lookups_remaining"]

      # API Key Daily Limit
      #
      # @return [Types::ApiKeyDailyLimit]
      def daily_limit = read("daily_limit") { |v| Types::ApiKeyDailyLimit.from_hash(v) }

      # API Key Monthly Limit
      #
      # @return [Types::ApiKeyMonthlyLimit]
      def monthly_limit = read("monthly_limit") { |v| Types::ApiKeyMonthlyLimit.from_hash(v) }

      # API Key Individual Limit
      #
      # @return [Types::ApiKeyIndividualLimit]
      def individual_limit
        read("individual_limit") { |v| Types::ApiKeyIndividualLimit.from_hash(v) }
      end

      # A list of allowed URLs. An empty list disables the check.
      #
      # @return [Array<String>]
      def allowed_urls = @hash["allowed_urls"]

      # Number of days to preserve personal data stored in your key usage history. Set to 0 to
      # prevent personal data storage
      #
      # @return [Integer]
      def redact_days = @hash["redact_days"]

      # API Key Notifications
      #
      # @return [Types::ApiKeyNotifications]
      def notifications = read("notifications") { |v| Types::ApiKeyNotifications.from_hash(v) }

      # Indicates which datasets are available and added by default to the address responses
      #
      # @return [Types::ApiKeyDatasets]
      def datasets = read("datasets") { |v| Types::ApiKeyDatasets.from_hash(v) }

      # Automated topup status
      #
      # @return [Types::ApiKeyAutomatedTopup]
      def automated_topups
        read("automated_topups") { |v| Types::ApiKeyAutomatedTopup.from_hash(v) }
      end

      # Current balance purchases attached to key.
      #
      # @return [Array<Types::ApiKeyCurrentPurchase>]
      def current_purchases
        read("current_purchases") do |v|
          v.map { |item| Types::ApiKeyCurrentPurchase.from_hash(item) }
        end
      end

      # Accept IP addresses forwarded in the `IDPC-Source-IP` header
      #
      # @return [Boolean]
      def ip_forwarding = @hash["ip_forwarding"]

      # Whether the key is enrolled in the premier support programme and monitored closely by our
      # devops team. Read-only; managed by our team.
      #
      # @return [Boolean]
      def premier_support = @hash["premier_support"]
    end
  end
end
