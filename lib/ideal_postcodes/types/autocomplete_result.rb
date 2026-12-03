# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # AutocompleteResponseResult
    class AutocompleteResult < Model
      # UK hits (the default `GBR` context) take the UK Address Suggestion shape, with `udprn`,
      # optional `umprn` and populated `urls`. Hits in other contexts take the Address Suggestion
      # shape, whose `urls` is empty.
      #
      # @return [Array<Types::UkAddressSuggestion, Types::AddressSuggestion>]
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
