CREATE TABLE Course (
	CID INT PRIMARY KEY,
	Cname VARCHAR(50),
	C_Description VARCHAR(100),
	C_fee REAL
);

CREATE TABLE Module(
	Mcode INT PRIMARY KEY,
	Mname VARCHAR(50),
	M_Description VARCHAR(100),
	No_OfCredits INT
);

CREATE TABLE Student(
	SID INT PRIMARY KEY,
	Sname VARCHAR(50),
	Address VARCHAR(100),
	dob DATE,
	NIC VARCHAR(12),
	CID INT,
	FOREIGN KEY(CID) REFERENCES Course(CID)
);


CREATE TABLE Offers(
	CID INT,
	Mcode INT,
	Accadamic_year	INT,
	Semester INT,
	PRIMARY KEY(CID, Mcode),
	FOREIGN KEY(CID) REFERENCES Course(CID),
	FOREIGN KEY(Mcode) REFERENCES Module(Mcode)
);

--CHECK CONSTRAINTS
ALTER TABLE Student
ADD CONSTRAINT chk_NIC
CHECK (
	LEN(NIC) = 10
	AND NIC LIKE '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][Vv]'
);

ALTER TABLE Module
ADD CONSTRAINT chk_Credits
CHECK (No_OfCredits IN (1, 2, 3, 4));



select *
from Student

select *
from Module

select *
from Offers

select *
from Course