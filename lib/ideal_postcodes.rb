# frozen_string_literal: true

require "json"
require "net/http"
require "openssl"
require "uri"

require_relative "ideal_postcodes/version"
require_relative "ideal_postcodes/errors"
require_relative "ideal_postcodes/transport"
require_relative "ideal_postcodes/generated"
require_relative "ideal_postcodes/operations"
require_relative "ideal_postcodes/base_client"
require_relative "ideal_postcodes/client"
