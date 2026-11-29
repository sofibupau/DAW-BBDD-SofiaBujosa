/*EXERCISE 1
We are going to create some useful tables for a Gym. We will start by creating the
following tables with SQL rent the following information:

• The CLIENT table includes information about people registered at the gym: client
ID, 
first name, 
last name, 
registration date, 
email,
phone number.

• The EQUIPMENT table includes information about the gym equipment: equipment
identifier (a unique number for each equipment), name, brand, category, availability
(true/false) and quantity.

• The RENT table includes information about who is rent which equipment:
rent identifier, client identifier, equipment identifier, start date and end date.

Consider the following:
a. Choose the most adequate attribute types depending on their content.
b. Establish the following constraints:
1. Set unique identifiers for each table.
2. The client identifier of the RENT must be a reference to the CLIENT table.
3. The equipment identifier of the RENT must be a reference to the EQUIPMENT
table.
4. The client email cannot be repeated.
5. The quantity of the EQUIPMENT cannot be zero or a negative number.
6. The category attribute can only take these values: Free Weight, Cardio,
Strength.
7. The availability default value is true.
8. The only information that can be empty is the end date
*/ 

CREATE DATABASE GYM;

USE GYM;

CREATE TABLE CLIENT (
    id_client int,
    first_name varchar(100),
    last_name varchar (100),
    registration_date date,
    email VARCHAR (100) UNIQUE, -- The client email cannot be repeated.
    phone_number VARCHAR (100), 
    primary key (id_client)
);

USE GYM;

CREATE TABLE EQUIPMENT (
    id_equipment INT PRIMARY KEY, 
    name_equipment VARCHAR (100),
    brand VARCHAR (100),
    category VARCHAR (100) CHECK (category IN ('Free Weight', 'Cardio', 'Strenght')),-- The category attribute can only take these values: Free Weight, Cardio,
Strength.
    availability BOOLEAN DEFAULT TRUE, -- The availability default value is true.
    quantity INT NOT NULL CHECK (quantity > 0) -- The quantity of the EQUIPMENT cannot be zero or a negative number.
);

CREATE TABLE RENT (
id_rent INT PRIMARY KEY,
id_client INT REFERENCES CLIENT,
id_equipment INT REFERENCES EQUIPMENT,
start_date VARCHAR (10) NOT NULL, 
end_date VARCHAR (10)
);
