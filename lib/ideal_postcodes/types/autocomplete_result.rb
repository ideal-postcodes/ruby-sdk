# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # AutocompleteResponseResult
    class AutocompleteResult < Model
      # @return [Array<Types::AddressSuggestion, Types::UkAddressSuggestion>]
      def hits = read("hits") { |v| v.map { |item| hydrate_hit(item) } }

      private

      def hydrate_hit(value)
        Union.hydrate(
          value,
          [
            [Types::UkAddressSuggestion, {}, %w[id suggestion udprn urls]]
          ],
          Types::AddressSuggestion
        )
      end
    end
  end
end
