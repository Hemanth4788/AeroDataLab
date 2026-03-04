CREATE TABLE Airlines (
    AirlineID   VARCHAR(10) PRIMARY KEY,
    AirlineName VARCHAR(100) NOT NULL,
    Country     VARCHAR(100) NOT NULL
);

CREATE TABLE Airports (
    AirportID   VARCHAR(10) PRIMARY KEY,
    AirportName VARCHAR(150) NOT NULL,
    City        VARCHAR(100) NOT NULL,
    Country     VARCHAR(100) NOT NULL
);

CREATE TABLE Flights (
    FlightID           VARCHAR(10) PRIMARY KEY,
    AirlineID          VARCHAR(10) NOT NULL,
    SourceAirport      VARCHAR(10) NOT NULL,
    DestinationAirport VARCHAR(10) NOT NULL,
    Distance           INT,
    CONSTRAINT fk_flights_airline
        FOREIGN KEY (AirlineID) REFERENCES Airlines (AirlineID),
    CONSTRAINT fk_flights_source_airport
        FOREIGN KEY (SourceAirport) REFERENCES Airports (AirportID),
    CONSTRAINT fk_flights_dest_airport
        FOREIGN KEY (DestinationAirport) REFERENCES Airports (AirportID)
);

CREATE TABLE Passengers (
    PassengerID VARCHAR(10) PRIMARY KEY,
    Age         INT,
    Gender      CHAR(1),
    Country     VARCHAR(100)
);

CREATE TABLE Bookings (
    BookingID   VARCHAR(10) PRIMARY KEY,
    PassengerID VARCHAR(10) NOT NULL,
    FlightID    VARCHAR(10) NOT NULL,
    BookingDate DATE NOT NULL,
    TicketPrice DECIMAL(18,2) NOT NULL,
    CONSTRAINT fk_bookings_passenger
        FOREIGN KEY (PassengerID) REFERENCES Passengers (PassengerID),
    CONSTRAINT fk_bookings_flight
        FOREIGN KEY (FlightID) REFERENCES Flights (FlightID)
);

CREATE TABLE FlightPerformance (
    FlightID      VARCHAR(10) PRIMARY KEY,
    DepartureTime DATETIME NOT NULL,
    ArrivalTime   DATETIME NOT NULL,
    DelayMinutes  INT NOT NULL,
    CONSTRAINT fk_perf_flight
        FOREIGN KEY (FlightID) REFERENCES Flights (FlightID)
);
