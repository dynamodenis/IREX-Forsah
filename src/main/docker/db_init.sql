-- Create the user if it doesn't exist
DO $$ 
BEGIN 
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'forsah') THEN
        CREATE USER forsah;
    END IF;
END $$;

-- Create the database if it doesn't exist
CREATE DATABASE irex_forsah;

-- Grant all privileges to the user on the database
GRANT ALL PRIVILEGES ON DATABASE irex_forsah TO forsah;
