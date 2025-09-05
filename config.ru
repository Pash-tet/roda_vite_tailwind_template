require_relative "config/application"
use(ViteRuby::DevServerProxy, ssl_verify_none: true) if ViteRuby.run_proxy?

if Env.development?
  run ->(env) { App.call(env) }
else
  run App.freeze.app
end
