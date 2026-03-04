-- Example bulk-load pattern for SQL Server.
-- Adjust file paths and options for your environment.

-- Airlines
BULK INSERT Airlines
FROM 'C:\path\to\datasets\airlines.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n'
);

-- Repeat similarly for:
-- Airports, Flights, Passengers, Bookings, FlightPerformance

-- For PostgreSQL, you can use:
-- \copy Airlines FROM 'C:/path/to/datasets/airlines.csv' DELIMITER ',' CSV HEADER;
