require "bundler/setup"
require "logger"
require "pathname"
require_relative "env"

APP_ROOT = Pathname(Dir.pwd).freeze
RACK_ENV = (ENV["RACK_ENV"] || "development").freeze

case Env.to_s
when "development"
  LOGGER = Logger.new($stdout)
  LOGGER.level = Logger::DEBUG
when "production", "staging"
  LOGGER = Logger.new($stdout)
  LOGGER.level = Logger::WARN
when "test"
  LOGGER = Logger.new("log/test.log")
  LOGGER.level = Logger::INFO
end

Bundler.require(:default, Env.to_s)
require "freezolite/auto"

# Dotenv.load!(".env.#{Env}")

require_relative "config"
