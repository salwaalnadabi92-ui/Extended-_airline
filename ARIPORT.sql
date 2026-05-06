 create database SkyTrack_Airline
 use SkyTrack_Airline

 create table Airport(
  IATA_code CHAR(3) PRIMARY KEY NOT NULL,
  name VARCHAR(100) NOT NULL,
  city VARCHAR(50) NOT NULL,
  country VARCHAR(50) NOT NULL
  );

  create table Passenger(
   national_ID INT IDENTITY PRIMARY KEY  NOT NULL,
   EmaiL VARCHAR(100) UNIQUE  NOT NULL,
   Full_name VARCHAR(100) NOT NULL,
   Nationality VARCHAR(50) NOT NULL,
   Date_oF_birth DATE NOT NULL,
   PHONE VARCHAR(20)
   );



    create table  Aircraft (
   registration_number VARCHAR(20) PRIMARY KEY NOT NULL,
    model VARCHAR(50) NOT NULL,
    manufacturer VARCHAR(50) NOT NULL,
    total_seating_capacity INT NOT NULL
    check (total_seating_capacity >0),
     year_of_manufacture INT
     );

       create table  CREW_MEMBER(
       FULL_NAME VARCHAR(100) NOT NULL,
       ROLE_crew VARCHAR(50) NOT NULL
       CHECK ( ROLE_crew IN ( 'Pilot', 'Co-Pilot', 'Flight Attendant', 'Engineer')),
        license_number VARCHAR(50) UNIQUE NOT NULL
        );

        create table  Flight (
        flight_number INT PRIMARY KEY NOT NULL,
        departure_datetime  datetime NOT NULL,
        arrival_datetime datetime NOT NULL,
        check (Arrival_datetime > departure_datetime),
        status   VARCHAR(50)     
    CHECK ( status IN ('Scheduled', 'Delayed', 'Cancelled', 'Completed')),

  
    registration_number1 VARCHAR(20),
    departure_link char(3)  NOT NULL,
     arrival_link  char(3) not null,
 

    FOREIGN KEY (registration_number1) REFERENCES  Aircraft(registration_number)  ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (departure_link ) REFERENCES  Airport (IATA_code )  ,
    FOREIGN KEY ( arrival_link) REFERENCES  Airport (IATA_code )  ON DELETE CASCADE  ON UPDATE CASCADE
    );



    -------Alter the following existing tables:Flight

   alter table Flight
   ADD gateF_id int NULL,
   AIRLINEF_ID INT;


   ALTER TABLE FLIGHT

    ADD CONSTRAINT FK_FLIGHT_AIRLINEF FOREIGN KEY (AIRLINEF_ID)  REFERENCES AIRLINE( AIRLINE_id ) ON DELETE NO ACTION ;

     ALTER TABLE FLIGHT 

   ADD CONSTRAINT FK_FLIGHT_GATEF FOREIGN KEY (gateF_id) REFERENCES GATE(gate_id) ON DELETE NO ACTION ;


    ALTER TABLE FLIGHT DROP CONSTRAINT FK_FLIGHT_AIRLINEF;

    ALTER TABLE FLIGHT  DROP CONSTRAINT FK_FLIGHT_GATEF ;

     ALTER TABLE FLIGHT
     drop column AIRLINE_ID;


    select* from FLIGHT

     -------Update at least 6 existing flights to assign them an airline and a gate. Use UPDATE statements 

      update flight set AIRLINEF_ID= 2    , gatef_id=16    where flight_number=1
    update flight set AIRLINEF_ID= 1    , gatef_id=17    where flight_number=2
    update flight set AIRLINEF_ID=  4   , gatef_id=18    where flight_number=3  
    update flight set AIRLINEF_ID=  5   , gatef_id= 19   where flight_number=4
    update flight set AIRLINEF_ID= 3    , gatef_id= 20   where flight_number=5

    -------------------------------------------------------------------------------------------------------



    create table booking (
    booking_id int  primary key ,
    seat_number VARCHAR(10)  not null, 
    class  VARCHAR(20)
      CHECK ( class IN ( 'Economy', 'Business', 'First')),
    price decimal(10,2) not null
      CHECK ( price > 0),
    booking_date date DEFAULT Getdate() not null,

    flight_number INT,
     national_ID int,

    FOREIGN KEY (flight_number) REFERENCES Passenger(national_ID)  ON DELETE CASCADE ON UPDATE CASCADE,
    
    FOREIGN KEY ( national_ID ) REFERENCES Flight(flight_number)  ON DELETE CASCADE ON UPDATE CASCADE,

    );


     create table flight_crew(
     flight_number int, 
      FOREIGN KEY (flight_number) REFERENCES  Flight(flight_number)  ON DELETE CASCADE ON UPDATE CASCADE,
       license_number VARCHAR(50) ,
       FOREIGN KEY (license_number) REFERENCES  CREW_MEMBER( license_number)  ON DELETE CASCADE ON UPDATE CASCADE,

       primary key ( flight_number,license_number)
       );



----------Create the following new tables:

create table Baggage(
baggage_id int primary key IDENTITY,
tag_number int NOT NULL UNIQUE,
weight_kg decimal(5,2) NOT NULL
CHECK (weight_kg >0),
 type VARCHAR(20)  NOT NULL
 CHECK ( type IN ('Cabin' ,'Checked' )),
  bobag_id int   NOT NULL , 
    FOREIGN KEY (  bobag_id) REFERENCES booking(booking_id)  ON DELETE CASCADE ON UPDATE CASCADE,
    );


create table FlightDelayLog(
 delay_id int  primary key IDENTITY,
  reason VARCHAR(150)   NOT NULL,
   duration_minutes int  NOT NULL
   CHECK ( duration_minutes > 0),
    recorded_at  date NOT NULL,
     flightdel_id int NOT NULL 
     FOREIGN KEY ( flightdel_id ) REFERENCES flight( flight_number)  ON DELETE CASCADE ON UPDATE CASCADE,
     );

     create table gate (
      gate_id int primary key IDENTITY,
       gate_code  char(3) NOT NULL,
        terminal_name VARCHAR(50)  NOT NULl,
        IATA_code CHAR(3) NOT NULL 
        CONSTRAINT FK_GATE_AIRPORT 
     FOREIGN KEY (IATA_code) REFERENCES airport (IATA_code)  ON DELETE CASCADE ON UPDATE CASCADE,
     CONSTRAINT UQ_GATE_CODE_AIRPORT 
     UNIQUE (GATE_CODE, IATA_code)
     );


create table Airline(
 AIRLINE_id int  primary key IDENTITY,
  iata_code  char(3) NOT NULL UNIQUE,
   name VARCHAR(50) NOT NULL UNIQUE,
    country VARCHAR(50) NOT NULL,
    contact_email  VARCHAR(50) NOT NULL UNIQUE
    );




 ------ Part 1: Insert Sample Data
    
      
      SELECT * FROM  Airport
      
INSERT INTO Airport (IATA_code, name, city, country) VALUES

('MCT', 'Muscat International Airport', 'Muscat', 'Oman'),
('DXB', 'Dubai International Airport', 'Dubai', 'UAE'),
('LHR', 'Heathrow Airport', 'London', 'UK'),
('KHD', 'King Khalid Airport', 'Riyadh', 'Saudi Arabia'),
('JFK', 'JFK Airport', 'New York', 'USA');


SELECT * FROM Aircraft

INSERT INTO Aircraft( registration_number, model, manufacturer,  total_seating_capacity ,YEAR_OF_MANUFACTURE) VALUES
('A320-001', 'A320', 'Airbus', 180 ,' 2015'),
('B737-001', 'B737', 'Boeing', 160 ,' 2012'),
('A380-001', 'A380', 'Airbus', 500 ,' 2016'),
('B787-001', 'B787', 'Boeing', 250 , '2018'),
('B777-001', 'B777', 'Airbus', 300 , '2013');



SELECT * FROM Flight

INSERT INTO Flight(flight_number,departure_datetime,  arrival_datetime , status,registration_number1, departure_link, arrival_link ) VALUES

(1, '2026-05-10 08:00:00', '2026-05-10 10:30:00', 'Scheduled', 'A320-001', 'MCT', 'DXB'),

(2, '2026-05-11 09:00:00', '2026-05-11 13:00:00', 'Completed', 'B737-001', 'DXB', 'LHR'),

(3, '2026-05-12 14:00:00', '2026-05-12 18:30:00', 'Delayed', 'A380-001', 'LHR', 'JFK'),

(4, '2026-05-13 06:00:00', '2026-05-13 08:00:00', 'Cancelled', 'B787-001', 'DXB', 'MCT'),

(5, '2026-05-14 11:00:00', '2026-05-14 15:00:00', 'Scheduled', 'A320-001', 'JFK', 'DXB');



select * from Passenger

INSERT INTO Passenger (Email,full_name, nationality,date_of_birth ,phone) VALUES
('ali1.ahmed@email.com', 'Ali Ahmed', 'Oman', '1995-03-15', '91234567'),

('sara1.khan@email.com', 'Sara Khan', 'Pakistan', '1998-07-22', '92345678'),

('john1.smith@email.com', 'John Smith', 'USA', '1990-11-10', '93456789'),

('fatima1.noor@email.com', 'Fatima Noor', 'UAE', '1997-01-05', '94567890'),

('ahmed1.hassan@email.com', 'Ahmed Hassan', 'Egypt', '1993-06-18', '95678901'),

('lina1.ali@email.com', 'Lina Ali', 'Jordan', '1999-09-30', '96789012'),

('david1.lee@email.com', 'David Lee', 'UK', '1988-12-25', '97890123'),

('maria1.garcia@email.com', 'Maria Garcia', 'Spain', '1996-04-12', '98901234');


select * from Booking


INSERT INTO Booking (booking_id, seat_number,class,price,national_ID ,flight_number) VALUES

(1, '12A', 'Economy', 150, 1, 1),

(2, '14B', 'Business', 300,  1, 2),

(3, '10C', 'Economy', 120, 2, 3),

(4, '1A',  'First',   500,  2, 4),

(5, '22D', 'Economy', 180, 3, 5),

(6, '3B',  'Business', 350,  3, 6),

(7, '18F', 'Economy', 160, 4, 7),

(8, '2A',  'First',   550,  5, 8);


select *from CREW_MEMBER


INSERT INTO CREW_MEMBER (FULL_NAME,role_CREW,License_number) VALUES


('Ahmed Al-Harthy', 'Pilot', 'LIC1001'),

('Sara Al-Balushi', 'Co-pilot', 'LIC1002'),

('John Williams', 'Flight Attendant', 'LIC1003'),

('Fatima Al-Zahra', 'Flight Attendant', 'LIC1004'),

('David Chen', 'Engineer', 'LIC1005'),

('Lina Hassan', 'Flight Attendant', 'LIC1006'),

('Omar Al-Said', 'Pilot', 'LIC1007'),

('Emily Brown', 'Co-pilot', 'LIC1008');


select * from flight_crew

INSERT INTO flight_crew (flight_number, license_number) VALUES

(1, 'LIC1001'), -- Pilot
(1, 'LIC1002'), -- Co-pilot
(1, 'LIC1003'), -- Attendant

-- Flight 2

(2, 'LIC1007'), -- Pilot
(2, 'LIC1008'), -- Co-pilot
(2, 'LIC1004'), -- Attendant

-- Flight 3

(3, 'LIC1001'),
(3, 'LIC1002'),
(3, 'LIC1006'),

-- Flight 4

(4, 'LIC1007'),
(4, 'LIC1008'),
(4, 'LIC1003'),

-- Flight 5

(5, 'LIC1001'),
(5, 'LIC1002'),
(5, 'LIC1004');





select * from Baggage

insert into Baggage(tag_number ,WEIGHT_KG, type ,bobag_id) values
(2001,5.5, 'Cabin', 2),
(2002,6.20 ,'Checked', 1),
(2003, 7.00,'Cabin', 2),
(2004,7.80, 'Checked', 3),
(2005,8.00 ,'Cabin', 2),
(2006, 5.3, 'Cabin', 4),
(2007, 4.5, 'Checked', 5),
(2008, 4.9, 'Cabin', 6),
(2009, 5.8, 'Checked', 7),
(2010, 6.5, 'Cabin', 8);




SELECT *FROM FlightDelayLog

INSERT INTO FlightDelayLog(reason, duration_minutes,recorded_at,flightdel_id ) VALUES 
('Technical issue', 30, '2026-05-01 10:30:00', 1),

('Weather conditions', 45, '2026-05-01 12:00:00', 2),

('Late arrival of aircraft', 20, '2026-05-02 09:15:00', 1),

('Air traffic congestion', 15, '2026-05-02 14:40:00', 3),

('Security check delay', 25, '2026-05-03 08:20:00',2);


select * from gate

insert into gate (gate_code,terminal_name,IATA_code) values
('A1', 'Terminal 1', 'MCT'),

('A2', 'Terminal 1', 'MCT'),

('B1', 'Terminal 2', 'DXB'),

('B2', 'Terminal 2', 'DXB'),

('C1', 'Terminal 3', 'KHD'),

('C1', 'Terminal 2', 'DXB'),

('D1', 'Terminal 1', 'DXB'),

('D2', 'Terminal 3', 'KHD');

SELECT * FROM Airline

insert into Airline(iata_code,name,country ,contact_email ) values 

('QR', 'Qatar Airways', 'Qatar', 'contact@qatarairways.com'),

('EK', 'Emirates', 'UAE', 'info@emirates.com'),

('SV', 'Saudi Airlines', 'Saudi Arabia', 'support@saudia.com'),

('BA', 'British Airways', 'UK', 'help@ba.com'),

('LH', 'Lufthansa', 'Germany', 'service@lufthansa.com');




--Part 2: UPDATE and DELETE
select *from flight

 --Update one flight status from 'Scheduled' to 'Completed'?
update flight 
set status = 'completed'
where status = 'scheduled';

-- Change one flight status from 'Delayed' to 'Cancelled'?
UPDATE FLIGHT
SET STATUS = 'cancelled'
WHERE STATUS =' Delayed';

--Increase all Economy class booking prices by 10%?
UPDATE BOOKING 
SET PRICE = PRICE *1.10
WHERE CLASS ='ECONOMY';

-- Update one passenger's phone number?
UPDATE PASSENGER 
SET PHONE = '9699123457'
WHERE  national_ID = 1;



-- Move one crew member to a different role?
UPDATE CREW_MEMBER 
SET ROLE_crew ='PILOT'
WHERE license_number ='LIC1004';



----DELETE TASK

 --Delete one cancelled flight?

SELECT * FROM FLIGHT 

DELETE FROM FLIGHT 
WHERE STATUS ='cancelled';


 --Delete one booking linked to a cancelled flight?
 DELETE FROM FLIGHT 
WHERE STATUS ='cancelled';

select *from booking
select * from  passenger
--Try to delete a passenger who has existing bookings. Observe what happens and write a short comment in your SQL file explaining the result?

select * from flight



--Part 3: Data Queries
--Basic Level


--1. List all flights and their current status, ordered by departure datetime from earliest to latest?

select flight_number , status 
from flight 
order by  departure_datetime  ASC;

--2. Show all passengers, ordered alphabetically by full name?
select full_name 
from  passenger
order by full_name;

select * from aircraft

--3. List all aircraft and their seating capacity, ordered from largest to smallest?


select  registration_number,total_seating_capacity
FROM aircraft
order by total_seating_capacity DESC;

--4. Show all bookings and their class. Display only distinct class values that exist in the system?

SELECT distinct CLASS 
FROM BOOKING ;




--5. List all flights that have a status of 'Delayed' or 'Cancelled'?

SELECT *
FROM FLIGHT 
WHERE STATUS IN ('Delayed' , 'Cancelled')

--6. Show all passengers whose nationality is 'Omani'?


SELECT *
FROM passenger
WHERE nationality = 'Oman';


--7. List all airports, ordered by country?

SELECT*
FROM AIRPORT 
ORDER BY country;





--Medium Level

--1. For each flight, show the flight number, the name of the origin airport, and the name of the destination airport?

SELECT f.flight_number,

       a1.name AS origin_airport,

       a2.name AS destination_airporT

FROM flight f
JOIN airport a1 ON f.flight_number= a1.IATA_code

JOIN airport a2 ON f.flight_number= a2.IATA_code;


--2. Show each booking along with the full name of the passenger who made it and the flight number it belongs to?
SELECT b.booking_id,

       p. full_name,

       f.flight_number
FROM booking b
JOIN passenger p ON b.national_id = p.national_id
JOIN flight f ON b.flight_number = f.flight_number;


--3. List all crew members assigned to flight 'SK101', showing their full name and role?



--4. Show all completed flights along with the aircraft model used on each flight?


--5. For each passenger, show their full name and the total number of bookings they have made. Order by booking count from highest to lowest?


--6. Show the total revenue collected from each booking class?


--7. Count how many flights each aircraft has been assigned to?


--8. List all flights that have more than one booking?

--9. Show the full details of all bookings — passenger name, flight number, origin airport, destination airport, class, and price paid?
















--------------------------------------------------------------------------------


--TASK--SKTRACKY_CHANGE_REQUEST

--Basic Level

-- List all airlines and their country of registration, ordered alphabetically by airline name.

SELECT name, country
FROM airline
ORDER BY name;


-- Show all gates and the airport they belong to.



SELECT g.gate_code, a.name
FROM gate g
JOIN airport a ON g.IATA_code = a.IATA_code;


-- List all baggage records and their type, ordered by weight from heaviest to lightest.


SELECT baggage_id, type ,weight_kg
FROM baggage
ORDER BY weight_kg DESC;


-- Show all delay log records and the flight they belong to, ordered by recorded datetime.

SELECT d.delay_id, f. flight_number, d.recorded_at

FROM  FlightDelayLog d

JOIN flight f ON d. flightdel_id = f. flight_number

ORDER BY d.recorded_at;


-- List all flights that currently have no gate assigned


SELECT flight_number
FROM flight
WHERE gateF_id IS NULL;





--Medium Level


--  Show each flight with its flight number, airline name, and gate code.


SELECT f.flight_number, a.name, g.gate_code

FROM flight f

JOIN airline a ON f.AIRLINEF_ID = a.airline_id

LEFT JOIN gate g ON f.gateF_id = g.gate_id;





-- List all baggage items along with the passenger name and flight number they are linked to.


SELECT b.baggage_id, p.full_name, f.flight_number

FROM baggage b

JOIN booking bk ON b.baggage_id = bk.booking_id

JOIN passenger p ON bk.national_id = p.national_id

JOIN flight f ON bk.flight_number = f.flight_number


-- Count the total number of baggage items per booking. Show the booking ID, passenger name, and baggage count.

SELECT bk.booking_id, p.full_name, COUNT(b.baggage_id) AS baggage_count

FROM booking bk

JOIN passenger p ON bk.national_id = p.national_id

LEFT JOIN baggage b ON bk.booking_id = b.baggage_id

GROUP BY bk.booking_id, p.full_name;





  
-- Show all delay logs including the flight number, airline name, delay reason, and duration in minutes.



SELECT f.flight_number, a.name, d.reason, d.duration_minutes

FROM FlightDelayLog d

JOIN flight f ON d.delay_id= f.flight_number

JOIN airline a ON f. AIRLINEF_ID = a.airline_id;



-- Find the total weight of checked baggage per flight. Show the flight number and total checked weight.

SELECT f.flight_number, SUM(b.WEIGHT_KG) AS total_weight

FROM baggage b

JOIN booking bk ON b.baggage_id = bk.booking_id

JOIN flight f ON bk.booking_id    = f.flight_number

GROUP BY f.flight_number;




-- Count how many flights each airline operates. Order from highest to lowest.

SELECT a.name, COUNT(f.flight_number) AS total_flights

FROM airline a

JOIN flight f ON a.airline_id = f.flight_number

GROUP BY a.name

ORDER BY total_flights DESC;




-- Show all flights that have been delayed more than once. Display the flight number and total number of delay records


SELECT f.flight_number, COUNT(d.delay_id) AS delay_count

FROM FlightDelayLog  d

JOIN flight f ON d.delay_id = f.flight_number

GROUP BY f.flight_number

HAVING COUNT(d.delay_id) > 1;