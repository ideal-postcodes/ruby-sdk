# frozen_string_literal: true

require_relative "lib/ideal_postcodes/version"

Gem::Specification.new do |spec|
  spec.name = "ideal_postcodes"
  spec.version = IdealPostcodes::VERSION
  spec.authors = ["Ideal Postcodes"]
  spec.email = ["support@ideal-postcodes.co.uk"]
  spec.summary = "Ruby client for the Ideal Postcodes API"
  spec.description = "UK address lookup, autocomplete and cleansing, plus email and phone " \
                     "validation, with the Ideal Postcodes API."
  spec.homepage = "https://docs.ideal-postcodes.co.uk/docs/sdks/ruby"
  spec.license = "Nonstandard"
  spec.required_ruby_version = ">= 3.3"

  spec.metadata = {
    "homepage_uri" => spec.homepage,
    "source_code_uri" => "https://github.com/ideal-postcodes/ruby-sdk",
    "bug_tracker_uri" => "https://github.com/ideal-postcodes/feedback/issues",
    "rubygems_mfa_required" => "true"
  }

  # An allowlist: nothing else ships.
  spec.files = Dir["lib/**/*.rb", "sig/**/*.rbs"] +
               %w[LICENSE README.md CHANGELOG.md].select { |f| File.exist?(File.join(__dir__, f)) }
  spec.require_paths = ["lib"]
end
