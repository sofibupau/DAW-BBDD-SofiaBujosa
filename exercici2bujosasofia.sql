
/*EXERCISE 2
We are going to modify the tables created in the first exercise*/


USE GYM;

 -- 1.Create a tier field in the EQUIPMENT table. Its domain is Free, Normal and Premium.

ALTER TABLE EQUIPMENT ADD tier VARCHAR (100) CHECK (tier IN ('Free', 'Normal', 'Premium')); 

-- 2.The quantity field must be equal to or greater than 3 

SHOW CREATE TABLE EQUIPMENT; 
/*I put in the first exercise "quantity INT NOT NULL CHECK (quantity > 0)" and not a name restriction so MYSQL created one by default.
So I used that command and I see that his name is "equipment_chk_2"*/ 

ALTER TABLE EQUIPMENT 
DROP CHECK equipment_chk_2;

ALTER TABLE EQUIPMENT 
ADD CONSTRAINT ck_quantity CHECK (quantity >= 3 ); 

-- 3.The registration date of a member must be later than March 13th, 2026.

 ALTER TABLE CLIENT ADD CHECK (registration_date > '2026-03-13'); 

-- 4. A rental's start time must be between 6:00 AM and 9:00 PM.

ALTER TABLE RENT ADD CHECK (start_date BETWEEN '06:00 AM' AND '09:00 PM'); 

-- 5.Remove the previous constraint quantity field. 
ALTER TABLE EQUIPMENT 
DROP CHECK equipment_chk_2;

-- 6. Delete the phone number column of the CLIENT table.
ALTER TABLE CLIENT DROP COLUMN phone_number; 

-- 7.Two equipments cannot have the same name

ALTER TABLE EQUIPMENT ADD UNIQUE (name_equipment); 

-- 8 . Change the rent table primary key to the combination of identifier fields

ALTER TABLE RENT DROP PRIMARY KEY;
ALTER TABLE RENT ADD PRIMARY KEY (id_rent, id_equipment, id_client);

-- 9. One client can only have one equipment on use at a time. Create a unique index to validate that.
CREATE UNIQUE INDEX OnlyOneEquipmentByClient_ix ON RENT (id_client);  

-- 10. RENAME CLIENT TABLE TO MEMBER

RENAME TABLE CLIENT TO MEMBER; 

-- 11 Remove the RENT TABLE
DROP TABLE RENT CASCADE;

/*12 Create a user with your name and a password. Give SELECT and INSERT
privileges on the EQUIPMENT table to that user*/ 

CREATE USER 'sbujosa' IDENTIFIED BY 'TASK02';
GRANT SELECT, INSERT ON EQUIPMENT TO sbujosa;




