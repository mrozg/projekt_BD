-- test PK
INSERT INTO dane_osb VALUES 
	('01101001000','Jan','Testowy');

-- test NOT NULL
INSERT INTO adr_pl VALUES  
	(8,'Kolorowa',1,2,NULL,8);

INSERT INTO wyjazd VALUES  
	(8,DATE'2026-12-06',NULL);

-- test UNIQUE
INSERT INTO auto VALUES  
	(8,'RQ5700RH');

INSERT INTO stud VALUES  
	(8,186732,2);

INSERT INTO uczestnik VALUES  
	(99,1,4);

-- test FK
INSERT INTO glowny VALUES  
	(1,'XX');

DELETE FROM panstwo WHERE kod_iso2 = 'SK';

-- test CHECK
INSERT INTO tra_slu VALUES 
	(99,'X')
	
-- test ARC
INSERT INTO bilet VALUES  
	(3,'LOT_943262');

INSERT INTO uczelnia VALUES  
	(1,'PL TEST01',1);

