USE project;

DROP TABLE IF EXISTS project.fact_flight_performance;
DROP TABLE IF EXISTS project.dim_airline;
DROP TABLE IF EXISTS project.dim_origin_airport;
DROP TABLE IF EXISTS project.dim_dest_airport;
DROP TABLE IF EXISTS project.dim_aircraft;
DROP TABLE IF EXISTS project.dim_cancellation;
DROP TABLE IF EXISTS project.dim_date;

CREATE TABLE IF NOT EXISTS `project`.`dim_airline` (
  `airline_key` INT NOT NULL AUTO_INCREMENT,
  `Reporting_Airline` VARCHAR(10) NULL DEFAULT NULL,
  `DOT_ID_Reporting_Airline` INT NULL DEFAULT NULL,
  `IATA_CODE_Reporting_Airline` VARCHAR(5) NULL DEFAULT NULL,
  PRIMARY KEY (`airline_key`),
  UNIQUE INDEX `uq_airline_dot` (`DOT_ID_Reporting_Airline` ASC) VISIBLE,
  UNIQUE INDEX `uq_airline_iata` (`IATA_CODE_Reporting_Airline` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci
;

CREATE TABLE IF NOT EXISTS `project`.`dim_aircraft` (
  `aircraft_key` INT NOT NULL AUTO_INCREMENT,
  `Tail_Number` VARCHAR(15) NOT NULL,
  PRIMARY KEY (`aircraft_key`),
  UNIQUE INDEX `uq_tail` (`Tail_Number` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci
;

CREATE TABLE IF NOT EXISTS `project`.`dim_cancellation` (
  `cancellation_key` INT NOT NULL AUTO_INCREMENT,
  `CancellationCode` VARCHAR(5) NULL DEFAULT NULL,
  PRIMARY KEY (`cancellation_key`),
  UNIQUE INDEX `CancellationCode_UNIQUE` (`CancellationCode` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci
;

CREATE TABLE IF NOT EXISTS `project`.`dim_date` (
  `date_key` INT NOT NULL AUTO_INCREMENT,
  `FlightDate` DATE NOT NULL,
  `Year` INT NULL DEFAULT NULL,
  `Quarter` INT NULL DEFAULT NULL,
  `Month` INT NULL DEFAULT NULL,
  `DayofMonth` INT NULL DEFAULT NULL,
  `DayOfWeek` INT NULL DEFAULT NULL,
  PRIMARY KEY (`date_key`),
  UNIQUE INDEX `uq_dim_date` (`FlightDate` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci
;

CREATE TABLE IF NOT EXISTS `project`.`dim_origin_airport` (
  `origin_airport_key` INT NOT NULL AUTO_INCREMENT,
  `OriginAirportID` INT NULL DEFAULT NULL,
  `Origin` VARCHAR(5) NULL DEFAULT NULL,
  `OriginCityName` VARCHAR(100) NULL DEFAULT NULL,
  `OriginState` VARCHAR(5) NULL DEFAULT NULL,
  `OriginStateName` VARCHAR(50) NULL DEFAULT NULL,
  PRIMARY KEY (`origin_airport_key`),
  UNIQUE INDEX `uq_origin_code` (`Origin` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci
;

CREATE TABLE IF NOT EXISTS `project`.`dim_dest_airport` (
  `dest_airport_key` INT NOT NULL AUTO_INCREMENT,
  `DestAirportID` INT NULL DEFAULT NULL,
  `Dest` VARCHAR(5) NULL DEFAULT NULL,
  `DestCityName` VARCHAR(100) NULL DEFAULT NULL,
  `DestState` VARCHAR(5) NULL DEFAULT NULL,
  `DestStateName` VARCHAR(50) NULL DEFAULT NULL,
  PRIMARY KEY (`dest_airport_key`),
  UNIQUE INDEX `uq_dest_code` (`Dest` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci
;

CREATE TABLE IF NOT EXISTS `project`.`fact_flight_performance` (
  `flight_id` INT NOT NULL AUTO_INCREMENT,
  `date_key` INT NULL DEFAULT NULL,
  `airline_key` INT NULL DEFAULT NULL,
  `aircraft_key` INT NULL DEFAULT NULL,
  `origin_airport_key` INT NULL DEFAULT NULL,
  `dest_airport_key` INT NULL DEFAULT NULL,
  `Flight_Number_Reporting_Airline` VARCHAR(15) NULL DEFAULT NULL,
  `CRSDepTime` TIME NULL DEFAULT NULL,
  `DepTime` TIME NULL DEFAULT NULL,
  `DepDelay` INT NULL DEFAULT NULL,
  `DepDelayMinutes` INT NULL DEFAULT NULL,
  `DepDel15` INT NULL DEFAULT NULL,
  `DepartureDelayGroups` INT NULL DEFAULT NULL,
  `DepTimeBlk` VARCHAR(20) NULL DEFAULT NULL,
  `TaxiOut` DECIMAL(10,2) NULL DEFAULT NULL,
  `WheelsOff` TIME NULL DEFAULT NULL,
  `cancellation_key` INT NULL DEFAULT NULL,
  `WheelsOn` TIME NULL DEFAULT NULL,
  `TaxiIn` DECIMAL(10,2) NULL DEFAULT NULL,
  `CRSArrTime` TIME NULL DEFAULT NULL,
  `ArrTime` TIME NULL DEFAULT NULL,
  `ArrDelay` INT NULL DEFAULT NULL,
  `ArrDelayMinutes` INT NULL DEFAULT NULL,
  `ArrDel15` DECIMAL(3,1) NULL DEFAULT NULL,
  `ArrivalDelayGroups` INT NULL DEFAULT NULL,
  `ArrTimeBlkStartTime` TIME NULL DEFAULT NULL,
  `ArrTimeBlkEndTime` TIME NULL DEFAULT NULL,
  `Cancelled` INT NULL DEFAULT NULL,
  `Diverted` INT NULL DEFAULT NULL,
  `CRSElapsedTime` INT NULL DEFAULT NULL,
  `ActualElapsedTime` INT NULL DEFAULT NULL,
  `AirTime` INT NULL DEFAULT NULL,
  `Flights` DECIMAL(3,1) NULL DEFAULT NULL,
  `Distance` DECIMAL(10,2) NULL DEFAULT NULL,
  `DistanceGroup` INT NULL DEFAULT NULL,
  `CarrierDelay` DECIMAL(10,2) NULL DEFAULT NULL,
  `WeatherDelay` DECIMAL(10,2) NULL DEFAULT NULL,
  `NASDelay` DECIMAL(10,2) NULL DEFAULT NULL,
  `SecurityDelay` INT NULL DEFAULT NULL,
  `LateAircraftDelay` INT NULL DEFAULT NULL,
  PRIMARY KEY (`flight_id`),
  INDEX `fk_fact_date` (`date_key` ASC) VISIBLE,
  INDEX `fk_fact_airline` (`airline_key` ASC) VISIBLE,
  INDEX `fk_fact_aircraft` (`aircraft_key` ASC) VISIBLE,
  INDEX `fk_fact_origin` (`origin_airport_key` ASC) VISIBLE,
  INDEX `fk_fact_dest` (`dest_airport_key` ASC) VISIBLE,
  INDEX `fk_fact_cancel` (`cancellation_key` ASC) VISIBLE, -- Added comma here
  CONSTRAINT `fk_fact_aircraft`
    FOREIGN KEY (`aircraft_key`)
    REFERENCES `project`.`dim_aircraft` (`aircraft_key`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_fact_airline`
    FOREIGN KEY (`airline_key`)
    REFERENCES `project`.`dim_airline` (`airline_key`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_fact_cancel`
    FOREIGN KEY (`cancellation_key`)
    REFERENCES `project`.`dim_cancellation` (`cancellation_key`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_fact_date`
    FOREIGN KEY (`date_key`)
    REFERENCES `project`.`dim_date` (`date_key`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_fact_dest`
    FOREIGN KEY (`dest_airport_key`)
    REFERENCES `project`.`dim_dest_airport` (`dest_airport_key`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_fact_origin`
    FOREIGN KEY (`origin_airport_key`)
    REFERENCES `project`.`dim_origin_airport` (`origin_airport_key`)
    ON DELETE CASCADE
    ON UPDATE CASCADE
) -- Table definition ends here
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci
;

