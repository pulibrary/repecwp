-- Adds a filename column to schema_migrations and populates it with each
-- applied migration's full file name from db/migrate/. Rails' own
-- schema_migrations.version is just the numeric timestamp prefix of that
-- file name (e.g. version '20160118041718' <-> file
-- db/migrate/20160118041718_create_papers.rb), so each row below is matched
-- on that same prefix.
--
-- Run with: psql -d <database> -f db/add_file_name_to_schema_migrations.sql
-- Run in the Rails console with: ActiveRecord::Base.connection.execute(File.read('add_file_name_to_schema_migrations.sql'))

ALTER TABLE schema_migrations ADD COLUMN IF NOT EXISTS filename varchar;

UPDATE schema_migrations SET filename = '20160118041718_create_papers.rb' WHERE version = '20160118041718';
UPDATE schema_migrations SET filename = '20160118042726_devise_create_users.rb' WHERE version = '20160118042726';
UPDATE schema_migrations SET filename = '20160118044003_add_columns_to_users.rb' WHERE version = '20160118044003';
UPDATE schema_migrations SET filename = '20160127050613_add_role_to_users.rb' WHERE version = '20160127050613';
UPDATE schema_migrations SET filename = '20160127140018_create_series.rb' WHERE version = '20160127140018';
UPDATE schema_migrations SET filename = '20160127140624_add_series_to_papers.rb' WHERE version = '20160127140624';
UPDATE schema_migrations SET filename = '20160127172245_create_archives.rb' WHERE version = '20160127172245';
UPDATE schema_migrations SET filename = '20160304181821_add_paper_url.rb' WHERE version = '20160304181821';
UPDATE schema_migrations SET filename = '20260928175225_entra_id_users.rb' WHERE version = '20260928175225';
