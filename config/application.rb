require_relative "db"

loader = Zeitwerk::Loader.new

# listened_folders = %w[app/routes app/helpers]
listened_folders = %w[app/routes app/helpers]
# loader.ignore(*listened_folders)
loader.push_dir("app")
# loader.push_dir("#{APP_ROOT}/app/jobs")
# loader.push_dir("#{APP_ROOT}/app/lib")
# loader.push_dir("#{APP_ROOT}/app/models")
# loader.push_dir("#{APP_ROOT}/app/views")
# loader.push_dir("#{APP_ROOT}/app/serializers")
# loader.push_dir("#{APP_ROOT}/app/services")

if Env.development?
  HotReloader.will_listen(loader, listened_folders)
else
  puts "Eager loading ..."
  HotReloader.eager_load(loader)
end
