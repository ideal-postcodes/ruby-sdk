# frozen_string_literal: true

module IdealPostcodes
  # The base of every response and type class. It holds the decoded JSON hash as
  # the API sent it: readers decode on first use, unknown fields survive in #to_h,
  # a field the API leaves out reads as nil and a list as empty. A value of the
  # wrong shape is returned as decoded, never raised on.
  class Model
    private_class_method :new

    # @param hash [Hash{String => Object}, Object] a decoded JSON value
    # @return [Model, Object] the model, or the value untouched when it is not a Hash
    def self.from_hash(hash)
      hash.is_a?(Hash) ? new(hash) : hash
    end

    def initialize(hash)
      @hash = hash
      @cache = {}
    end

    # @return [Hash{String => Object}] the decoded JSON object, unknown fields included
    def to_h
      @hash
    end

    # @param key [String] the field name as the API spells it
    # @return [Object, nil] the decoded JSON value, undecoded
    def [](key)
      @hash[key]
    end

    def ==(other)
      other.instance_of?(self.class) && other.to_h == @hash
    end
    alias eql? ==

    def hash
      [self.class, @hash].hash
    end

    def inspect
      "#<#{self.class.name} #{@hash.inspect}>"
    end

    private

    # The value under key, decoded by the block once and memoised; nil stays nil.
    def read(key)
      return @cache[key] if @cache.key?(key)

      value = @hash[key]
      @cache[key] = value.nil? ? nil : yield(value)
    end

    # The list under key, each item decoded by the block once and memoised.
    def read_list(key, &)
      return @cache[key] if @cache.key?(key)

      @cache[key] = list_items(@hash[key], &)
    end

    # A value that is not an Array, nil included, reads as empty.
    def list_items(value, &)
      return [] unless value.is_a?(Array)

      block_given? ? value.map(&) : value
    end
  end

  # Picks a union's variant by its rules, in order: a rule matches when every
  # match field holds one of its values and every required key is present.
  module Union
    # @return [Model, Object] the matching variant, else fallback's, else the value untouched
    def self.hydrate(value, rules, fallback = nil)
      return value unless value.is_a?(Hash)

      rule = rules.find { |_, match, required| matches?(value, match, required) }
      return rule[0].from_hash(value) if rule

      fallback ? fallback.from_hash(value) : value
    end

    def self.matches?(value, match, required)
      match.all? { |key, values| value.key?(key) && values.include?(value[key]) } &&
        required.all? { |key| value.key?(key) }
    end
    private_class_method :matches?
  end
end
