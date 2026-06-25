USE project;

CREATE TABLE flight_performance (
    -- 0. Primary Key for database management
    flight_id INT AUTO_INCREMENT PRIMARY KEY,

    -- 1. Time Period
    `Year` INT,
    `Quarter` INT,
    `Month` INT,
    `DayofMonth` INT,
    `DayOfWeek` INT,
    `FlightDate` DATE,

    -- 2. Airline
    `Reporting_Airline` VARCHAR(10),
    `DOT_ID_Reporting_Airline` INT,
    `IATA_CODE_Reporting_Airline` VARCHAR(5),
    `Tail_Number` VARCHAR(15),
    `Flight_Number_Reporting_Airline` VARCHAR(15),

    -- 3. Origin
    `OriginAirportID` INT,
    `OriginAirportSeqID` INT,
    `OriginCityMarketID` INT,
    `Origin` VARCHAR(5),
    `OriginCityName` VARCHAR(100),
    `OriginState` VARCHAR(5),
    `OriginStateFips` VARCHAR(5),
    `OriginStateName` VARCHAR(50),
    `OriginWac` INT,

    -- 4. Destination
    `DestAirportID` INT,
    `DestAirportSeqID` INT,
    `DestCityMarketID` INT,
    `Dest` VARCHAR(5),
    `DestCityName` VARCHAR(100),
    `DestState` VARCHAR(5),
    `DestStateFips` VARCHAR(5),
    `DestStateName` VARCHAR(50),
    `DestWac` INT,

    -- 5. Departure Performance
    `CRSDepTime` VARCHAR(4),
    `DepTime` VARCHAR(4),
    `DepDelay` DECIMAL(10,2),
    `DepDelayMinutes` DECIMAL(10,2),
    `DepDel15` DECIMAL(3,1),
    `DepartureDelayGroups` INT,
    `DepTimeBlk` VARCHAR(20),
    `TaxiOut` DECIMAL(10,2),
    `WheelsOff` VARCHAR(4),

    -- 6. Arrival Performance
    `WheelsOn` VARCHAR(4),
    `TaxiIn` DECIMAL(10,2),
    `CRSArrTime` VARCHAR(4),
    `ArrTime` VARCHAR(4),
    `ArrDelay` DECIMAL(10,2),
    `ArrDelayMinutes` DECIMAL(10,2),
    `ArrDel15` DECIMAL(3,1),
    `ArrivalDelayGroups` INT,
    `ArrTimeBlk` VARCHAR(20),

    -- 7. Cancellations & Diversions
    `Cancelled` DECIMAL(3,1),
    `CancellationCode` VARCHAR(5),
    `Diverted` DECIMAL(3,1),

    -- 8. Flight Summaries
    `CRSElapsedTime` DECIMAL(10,2),
    `ActualElapsedTime` DECIMAL(10,2),
    `AirTime` DECIMAL(10,2),
    `Flights` DECIMAL(3,1),
    `Distance` DECIMAL(10,2),
    `DistanceGroup` INT,

    -- 9. Delay Causes
    `CarrierDelay` DECIMAL(10,2),
    `WeatherDelay` DECIMAL(10,2),
    `NASDelay` DECIMAL(10,2),
    `SecurityDelay` DECIMAL(10,2),
    `LateAircraftDelay` DECIMAL(10,2),

    -- 10. Special Gate/Ground Time
    `FirstDepTime` VARCHAR(4),
    `TotalAddGTime` DECIMAL(10,2),
    `LongestAddGTime` DECIMAL(10,2),

    -- 11. Diversion Summary
    `DivAirportLandings` INT,
    `DivReachedDest` DECIMAL(3,1),
    `DivActualElapsedTime` DECIMAL(10,2),
    `DivArrDelay` DECIMAL(10,2),
    `DivDistance` DECIMAL(10,2),

    -- 12. Diversion 1 Details
    `Div1Airport` VARCHAR(5),
    `Div1AirportID` INT,
    `Div1AirportSeqID` INT,
    `Div1WheelsOn` VARCHAR(4),
    `Div1TotalGTime` DECIMAL(10,2),
    `Div1LongestGTime` DECIMAL(10,2),
    `Div1WheelsOff` VARCHAR(4),
    `Div1TailNum` VARCHAR(15),

    -- 13. Diversion 2 Details
    `Div2Airport` VARCHAR(5),
    `Div2AirportID` INT,
    `Div2AirportSeqID` INT,
    `Div2WheelsOn` VARCHAR(4),
    `Div2TotalGTime` DECIMAL(10,2),
    `Div2LongestGTime` DECIMAL(10,2),
    `Div2WheelsOff` VARCHAR(4),
    `Div2TailNum` VARCHAR(15),

    -- 14. Diversion 3 Details
    `Div3Airport` VARCHAR(5),
    `Div3AirportID` INT,
    `Div3AirportSeqID` INT,
    `Div3WheelsOn` VARCHAR(4),
    `Div3TotalGTime` DECIMAL(10,2),
    `Div3LongestGTime` DECIMAL(10,2),
    `Div3WheelsOff` VARCHAR(4),
    `Div3TailNum` VARCHAR(15),

    -- 15. Diversion 4 Details
    `Div4Airport` VARCHAR(5),
    `Div4AirportID` INT,
    `Div4AirportSeqID` INT,
    `Div4WheelsOn` VARCHAR(4),
    `Div4TotalGTime` DECIMAL(10,2),
    `Div4LongestGTime` DECIMAL(10,2),
    `Div4WheelsOff` VARCHAR(4),
    `Div4TailNum` VARCHAR(15),

    -- 16. Diversion 5 Details
    `Div5Airport` VARCHAR(5),
    `Div5AirportID` INT,
    `Div5AirportSeqID` INT,
    `Div5WheelsOn` VARCHAR(4),
    `Div5TotalGTime` DECIMAL(10,2),
    `Div5LongestGTime` DECIMAL(10,2),
    `Div5WheelsOff` VARCHAR(4),
    `Div5TailNum` VARCHAR(15)
);