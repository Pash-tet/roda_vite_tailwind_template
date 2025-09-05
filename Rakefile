require "vite_ruby"
Rake.add_rakelib "lib/tasks"

ViteRuby.install_tasks

desc "Run server"
task :server do
  # exec "bundle exec falcon serve -b http://localhost:3000 --threaded"
  exec "bundle exec iodine -p 3000 -t 1 -w 1"
  # exec "bundle exec thin -R config.ru -a 127.0.0.1 -p 3000 start"
end

desc "Run app console"
task :console do
  sh "ruby bin/console"
end
