CREATE OR REFRESH STREAMING TABLE ubereats.default.bronze_mssql_users
AS SELECT 
  *,
  _metadata.file_path AS source_file,
  _metadata.file_modification_time AS ingestion_time
FROM STREAM read_files(
  '/Volumes/ubereats/default/mssql_users', 
  format => 'json',
  inferSchema => true,
  maxFilesPerTrigger => 10000
);

CREATE OR REFRESH STREAMING TABLE ubereats.default.bronze_postgres_drivers
AS SELECT 
  *,
  _metadata.file_path AS source_file,
  _metadata.file_modification_time AS ingestion_time
FROM STREAM read_files(
  '/Volumes/ubereats/default/postgres_drivers', 
  format => 'json',
  inferSchema => true,
  maxFilesPerTrigger => 10000
);

CREATE OR REFRESH STREAMING TABLE ubereats.default.bronze_mysql_restaurants
AS SELECT 
  *,
  _metadata.file_path AS source_file,
  _metadata.file_modification_time AS ingestion_time
FROM STREAM read_files(
  '/Volumes/ubereats/default/mysql_restaurants', 
  format => 'json',
  inferSchema => true,
  maxFilesPerTrigger => 10000
);

CREATE OR REFRESH STREAMING TABLE ubereats.default.bronze_kafka_orders
AS SELECT 
  *,
  _metadata.file_path AS source_file,
  _metadata.file_modification_time AS ingestion_time
FROM STREAM read_files(
  '/Volumes/ubereats/default/kafka_orders', 
  format => 'json',
  inferSchema => true,
  maxFilesPerTrigger => 10000
);

CREATE OR REFRESH STREAMING TABLE ubereats.default.bronze_kafka_status
AS SELECT 
  *,
  _metadata.file_path AS source_file,
  _metadata.file_modification_time AS ingestion_time
FROM STREAM read_files(
  '/Volumes/ubereats/default/kafka_status', 
  format => 'json',
  inferSchema => true,
  maxFilesPerTrigger => 10000
);