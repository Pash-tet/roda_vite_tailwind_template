require_relative "init"
db_name = "db/#{Env}.db"
DB = Sequel.sqlite(db_name)

DB.extension :date_arithmetic
# DB.extension :pg_auto_parameterize
# DB.extension :pg_json
DB.extension :pagination
DB.extension :null_dataset
# DB.extension :async_thread_pool
DB.extension :pagination

warn "\033[0;34mRACK_ENV=#{RACK_ENV}\033[0m"
warn "\033[0;34mDB connected: #{db_name}\033[0m"

DB.loggers << LOGGER

# Sequel.extension :symbol_aref
# Sequel.extension :fiber_concurrency
Sequel::Model.cache_associations = false if Env.development?
Sequel::Model.plugin :association_dependencies
Sequel::Model.plugin :dataset_associations
Sequel::Model.plugin :json_serializer
Sequel::Model.plugin :enum
# Sequel::Model.plugin :skip_saving_columns
Sequel::Model.plugin :timestamps, create: :created_at, update: :updated_at, update_on_create: true
# Sequel::Model.plugin :column_encryption do |enc|
#   enc.key 0, ENV["SEQUEL_COLUMN_ENCRYPTION_KEY"]
# end
Sequel::Model.plugin :validation_helpers
