module Env
  TYPES = %w[development production test].freeze

  class << self
    TYPES.each do |env_type|
      define_method :"#{env_type}?" do
        environment == env_type
      end
    end

    def to_s
      environment
    end

    private

    def environment
      @environment ||= ENV.fetch("RACK_ENV", "development")
    end
  end
end
