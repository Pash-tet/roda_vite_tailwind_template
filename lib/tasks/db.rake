
namespace :db do
  task :init_app do |_t, _args|
    require_relative "../../config/init"
  end

  task init_db: [:init_app] do |_t, _args|
    require_relative "../../config/db"
  end

  task init_models: [:init_app] do |_t, _args|
    Dir["app/models/**/*.rb"].each { |m| load m }
  end

  desc "Create database"
  task create: [:init_app] do |_t, _args|
    # command = "createdb -U postgres #{db_name}"
    # warn command
    # Kernel.system(command)
    # command = "sudo -u postgres psql -c \"ALTER USER postgres WITH PASSWORD '#{ENV["POSTGRES_PASSWORD"]}';\""
    # warn command
    # Kernel.system(command)
  end

  desc "Create migration"
  task :create_migration, [:name] do |_task, args|
    if args[:name].nil?
      puts "Please provide migration name 'rake db:create_migration[*migration name*]'"
    else
      template = "Sequel.migration do\n\s\sup do\n\s\send\n\n\s\sdown do\n\s\send\nend\n"
      version = `ls -1v db/migrations/*.rb |tail -n1 |head -n1|rev|cut -d'/' -f1|rev|cut -d'_' -f1`.chomp.to_i + 1
      version_number = "0" * (4 - version.to_s.size) + version.to_s
      migration_file = "./db/migrations/#{version_number}_#{args[:name]}.rb"
      File.write(migration_file, template)
      puts "Migration #{migration_file} created"
    end
  end

  desc "Drop database"
  task drop: [:init_app] do |_t, _args|
    command = "dropdb -U postgres #{db_name}"
    warn command
    Kernel.system(command)
  end

  desc "Run migrations"
  task :migrate, [:version] => [:init_db] do |_t, args|
    Sequel.extension :migration
    # DB.extension :pg_triggers

    version = args[:version].to_i if args[:version]

    next if Sequel::Migrator.is_current?(DB, "db/migrations") and version.nil?

    Sequel::Migrator.run(DB, "db/migrations", target: version)
    task("db:dump").invoke
  end

  desc "Rollback the last migrate"
  task :rollback, [:number] => [:init_db] do |_t, args|
    # version = DB["SELECT MAX(version) FROM schema_info"].first&.dig(:max)
    # next unless version
    number = args[:number].nil? ? 2 : args[:number].to_i + 1
    version = `ls -1v db/migrations/*.rb |tail -n#{number} |head -n1|rev|cut -d'/' -f1|rev|cut -d'_' -f1`.chomp
    puts version
    task("db:migrate").invoke(version)
  end

  desc "Dump database"
  task dump: [:init_db] do |_t, _args|
    sh "bundle exec sequel -D #{DB.url} > db/schema.rb"
  end

  desc "Update model annotations"
  task annotate: [:init_models] do
    require "sequel/annotate"
    Sequel::Annotate.annotate(Dir["app/models/**/*.rb"], border: true)
  end
end

def db_name
  Settings.database.name
end
