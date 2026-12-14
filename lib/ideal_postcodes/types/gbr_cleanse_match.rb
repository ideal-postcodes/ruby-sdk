# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # Address Match
    class GbrCleanseMatch < Model
      # The address searched, which is your query with any `postcode`, `post_town` or `county` from
      # the request appended
      #
      # @return [String]
      def query = @hash["query"]

      # The nearest address. Weak or nonsense input still returns one, so check `confidence` and
      # `fit` before using it
      #
      # @return [Types::Address]
      def match = read("match") { |v| Types::Address.from_hash(v) }

      # The number of candidate addresses the search considered, up to 10. Cleanse returns the
      # closest one.
      #
      # @return [Integer]
      def count = @hash["count"]

      # The share of your input found in the matched address, from 0 to 1. Words the address does
      # not explain lower it, so a wrong address scores a low fit. Elements you leave out do not
      # lower it. Read it alongside `confidence`: a correct address given with little detail and a
      # wrong address can have similar confidence, but the wrong one has the lower fit.
      #
      # @return [Float]
      def fit = @hash["fit"]

      # The share of the matched address that your input confirms, from 0 to 1. Each incorrect,
      # missing or misspelt element lowers it, so an input without a postcode or post town scores
      # lower even when the address is right. It is also lowered when another address matches the
      # input nearly as well. 0 means no element of the matched address appears in the input: the
      # address is a guess, but it is still returned and still costs a lookup.
      #
      # @return [Float]
      def confidence = @hash["confidence"]

      # How closely the organisation of the matched address appears in the input. FULL: appears in
      # the input in full. PARTIAL: appears with small differences, such as an abbreviation or a
      # typo. INCORRECT: only a trace appears in the input. MISSING: does not appear in the input.
      # NA: the matched address has no such element.
      #
      # @return [String]
      def organisation_match = @hash["organisation_match"]

      # How closely the premise of the matched address appears in the input. FULL: appears in the
      # input in full. PARTIAL: appears with small differences, such as an abbreviation or a typo.
      # INCORRECT: only a trace appears in the input. MISSING: does not appear in the input. NA: the
      # matched address has no such element.
      #
      # @return [String]
      def premise_match = @hash["premise_match"]

      # How closely the postcode of the matched address appears in the input. FULL: appears in the
      # input in full. PARTIAL: appears with small differences, such as an abbreviation or a typo.
      # INCORRECT: only a trace appears in the input. MISSING: does not appear in the input. NA: the
      # matched address has no such element.
      #
      # @return [String]
      def postcode_match = @hash["postcode_match"]

      # How closely the street of the matched address appears in the input. FULL: appears in the
      # input in full. PARTIAL: appears with small differences, such as an abbreviation or a typo.
      # INCORRECT: only a trace appears in the input. MISSING: does not appear in the input. NA: the
      # matched address has no such element.
      #
      # @return [String]
      def thoroughfare_match = @hash["thoroughfare_match"]

      # How closely the locality of the matched address appears in the input. FULL: appears in the
      # input in full. PARTIAL: appears with small differences, such as an abbreviation or a typo.
      # INCORRECT: only a trace appears in the input. MISSING: does not appear in the input. NA: the
      # matched address has no such element.
      #
      # @return [String]
      def locality_match = @hash["locality_match"]

      # How closely the post town of the matched address appears in the input. FULL: appears in the
      # input in full. PARTIAL: appears with small differences, such as an abbreviation or a typo.
      # INCORRECT: only a trace appears in the input. MISSING: does not appear in the input. NA: the
      # matched address has no such element.
      #
      # @return [String]
      def post_town_match = @hash["post_town_match"]
    end
  end
end
