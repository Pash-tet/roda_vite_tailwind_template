require "roda"

class App < Roda
  if Env.development?
    use BetterErrors::Middleware
    # use Rack::MiniProfiler
    # Rack::MiniProfiler.config.position = "bottom-right"
    # use(ViteRuby::DevServerProxy, ssl_verify_none: true) if ViteRuby.run_proxy?
    # use Rack::Static, {urls: ["/vite-dev/"], root: "public"}
    # plugin(:enhanced_logger)
  end
  # require("#{APP_ROOT}/plugins/phlex")

  plugin :route_csrf
  plugin :public
  # plugin :enhanced_logger
  plugin :flash
  plugin :r
  plugin :vite
  plugin :render, views: "app/views"
  # plugin :phlex, layout: Layout
  # plugin :phlex, layout: Layout, layout_opts: {}, delegate: true

  # Dir["app/routes/**/*.rb", "app/helpers/**/*.rb"].each { |file| load file }

  route do |r|
    r.public

    r.root do
      view("home")
    end
  end
end
