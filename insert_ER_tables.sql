USE project;

-- 1. Aircraft (Clean Tail Numbers)
INSERT IGNORE INTO `project`.`dim_aircraft` (`Tail_Number`)
SELECT DISTINCT UPPER(TRIM(`Tail_Number`)) 
FROM `project`.`flight_performance` 
WHERE `Tail_Number` IS NOT NULL;

-- 2. Origin Airports (Clean Origin Codes)
INSERT IGNORE INTO `project`.`dim_origin_airport` (`OriginAirportID`, `Origin`, `OriginCityName`, `OriginState`, `OriginStateName`)
SELECT DISTINCT `OriginAirportID`, UPPER(TRIM(`Origin`)), `OriginCityName`, `OriginState`, `OriginStateName`
FROM `project`.`flight_performance` WHERE `OriginAirportID` IS NOT NULL;

-- 3. Destination Airports (Clean Dest Codes)
INSERT IGNORE INTO `project`.`dim_dest_airport` (`DestAirportID`, `Dest`, `DestCityName`, `DestState`, `DestStateName`)
SELECT DISTINCT `DestAirportID`, UPPER(TRIM(`Dest`)), `DestCityName`, `DestState`, `DestStateName`
FROM `project`.`flight_performance` WHERE `DestAirportID` IS NOT NULL;

-- 4. Date (Standardize Dates)
INSERT IGNORE INTO `project`.`dim_date` (`FlightDate`, `Year`, `Quarter`, `Month`, `DayofMonth`, `DayOfWeek`)
SELECT DISTINCT `FlightDate`, `Year`, `Quarter`, `Month`, `DayofMonth`, `DayOfWeek`
FROM `project`.`flight_performance` WHERE `FlightDate` IS NOT NULL;

-- 5. Airline
INSERT IGNORE INTO `project`.`dim_airline` (`Reporting_Airline`, `DOT_ID_Reporting_Airline`, `IATA_CODE_Reporting_Airline`)
SELECT DISTINCT `Reporting_Airline`, `DOT_ID_Reporting_Airline`, `IATA_CODE_Reporting_Airline`
FROM `project`.`flight_performance` WHERE `DOT_ID_Reporting_Airline` IS NOT NULL;

-- 6. Cancellation
INSERT IGNORE INTO `project`.`dim_cancellation` (`CancellationCode`)
SELECT DISTINCT `CancellationCode` FROM `project`.`flight_performance` WHERE `CancellationCode` IS NOT NULL;


INSERT INTO `project`.`fact_flight_performance` (
    `date_key`, `airline_key`, `aircraft_key`, `origin_airport_key`, `dest_airport_key`,
    `Flight_Number_Reporting_Airline`, `CRSDepTime`, `DepTime`, `DepDelay`, `DepDelayMinutes`,
    `DepDel15`, `DepartureDelayGroups`, `DepTimeBlk`, `TaxiOut`, `WheelsOff`,
    `cancellation_key`, `WheelsOn`, `TaxiIn`, `CRSArrTime`, `ArrTime`, `ArrDelay`,
    `ArrDelayMinutes`, `ArrDel15`, `ArrivalDelayGroups`, `ArrTimeBlkStartTime`, `ArrTimeBlkEndTime`,
    `Cancelled`, `Diverted`, `CRSElapsedTime`, `ActualElapsedTime`, `AirTime`,
    `Flights`, `Distance`, `DistanceGroup`, `CarrierDelay`, `WeatherDelay`,
    `NASDelay`, `SecurityDelay`, `LateAircraftDelay`
)
SELECT 
    d.`date_key`, al.`airline_key`, ac.`aircraft_key`, o.`origin_airport_key`, dst.`dest_airport_key`,
    raw.`Flight_Number_Reporting_Airline`,
STR_TO_DATE(LPAD(REPLACE(raw.`CRSDepTime`, '2400', '0000'), 4, '0'), '%H%i'),
    STR_TO_DATE(LPAD(REPLACE(raw.`DepTime`, '2400', '0000'), 4, '0'), '%H%i'),
    raw.`DepDelay`, raw.`DepDelayMinutes`, raw.`DepDel15`, raw.`DepartureDelayGroups`, raw.`DepTimeBlk`, 
    raw.`TaxiOut`, 
    STR_TO_DATE(LPAD(REPLACE(raw.`WheelsOff`, '2400', '0000'), 4, '0'), '%H%i'),
    can.`cancellation_key`, 
    STR_TO_DATE(LPAD(REPLACE(raw.`WheelsOn`, '2400', '0000'), 4, '0'), '%H%i'),
    raw.`TaxiIn`, 
    STR_TO_DATE(LPAD(REPLACE(raw.`CRSArrTime`, '2400', '0000'), 4, '0'), '%H%i'),
    STR_TO_DATE(LPAD(REPLACE(raw.`ArrTime`, '2400', '0000'), 4, '0'), '%H%i'),
    raw.`ArrDelay`, raw.`ArrDelayMinutes`, raw.`ArrDel15`, raw.`ArrivalDelayGroups`,
    -- Fix: Handle the time range string '1900-1959'
    STR_TO_DATE(SUBSTRING(raw.`ArrTimeBlk`, 1, 4), '%H%i'),
    STR_TO_DATE(SUBSTRING(raw.`ArrTimeBlk`, 6, 4), '%H%i'),
    raw.`Cancelled`, raw.`Diverted`, raw.`CRSElapsedTime`, raw.`ActualElapsedTime`,
    raw.`AirTime`, raw.`Flights`, raw.`Distance`, raw.`DistanceGroup`, raw.`CarrierDelay`,
    raw.`WeatherDelay`, raw.`NASDelay`, raw.`SecurityDelay`, raw.`LateAircraftDelay`
FROM `project`.`flight_performance` AS raw
LEFT JOIN `project`.`dim_date` d ON raw.`FlightDate` = d.`FlightDate`
LEFT JOIN `project`.`dim_airline` al ON raw.`DOT_ID_Reporting_Airline` = al.`DOT_ID_Reporting_Airline`
-- CRITICAL: Join using TRIM to match the cleaned Dimensions
LEFT JOIN `project`.`dim_aircraft` ac ON UPPER(TRIM(raw.`Tail_Number`)) = ac.`Tail_Number`
LEFT JOIN `project`.`dim_origin_airport` o ON UPPER(TRIM(raw.`Origin`)) = o.`Origin`
LEFT JOIN `project`.`dim_dest_airport` dst ON UPPER(TRIM(raw.`Dest`)) = dst.`Dest`
LEFT JOIN `project`.`dim_cancellation` can ON raw.`CancellationCode` = can.`CancellationCode`
WHERE raw.`Tail_Number` IS NOT NULL;