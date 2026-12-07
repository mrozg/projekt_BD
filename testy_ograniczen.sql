/* TEST PK 
 * 
 * ORA-00001: unique constraint (FERRARI_3.DANE_OSB_PK) violated on table FERRARI_3.DANE_OSB columns (PESEL)
ORA-03301: (ORA-00001 details) row with column values (PESEL:'01101001000') already exists 
 */

INSERT INTO dane_osb VALUES 
	('01101001000','Jan','Testowy');

INSERT INTO wyjazd VALUES 
	(1,DATE'2027-02-01',DATE'2027-07-01');

INSERT INTO panstwo VALUES 
	('SK','Słowacja',FALSE);

INSERT INTO glowny VALUES 
	(3,'IT');

INSERT INTO lokacja VALUES 
	(1,1);

/* TEST NOT NULL
 * 
 * ORA-01400: cannot insert NULL into ("FERRARI_3"."ADR_PL"."KOD_POCZTOWY")
 */
INSERT INTO adr_pl VALUES  
	(8,'Kolorowa',1,2,NULL,8);

INSERT INTO wyjazd VALUES  
	(8,DATE'2026-12-06',NULL);

INSERT INTO dane_osb VALUES 
	('96021586559','Diana',NULL);

INSERT INTO wyplata VALUES 
	(9,NULL,'EUR',FALSE,9);

INSERT INTO dane_kont_pl VALUES 
	(9,NULL,'+48123456789',9);

/* test UNIQUE
 * 
 * ORA-00001: unique constraint (FERRARI_3.AUTO_NR_REJESTRACYJNY_UN) violated on table FERRARI_3.AUTO columns (NR_REJESTRACYJNY)
ORA-03301: (ORA-00001 details) row with column values (NR_REJESTRACYJNY:'RQ5700RH') already exists
 */
INSERT INTO auto VALUES  
	(8,'RQ5700RH');

INSERT INTO stud VALUES  
	(8,186732,2);

INSERT INTO uczestnik VALUES  
	(99,1,4);

INSERT INTO dane_kont_pl VALUES 
	(9,'rprevost@wsrh.edu.pl','+48123456789',9);

INSERT INTO osoba VALUES 
	(99,9,'01101001000')

/* TEST FK
 * 
 * ORA-02291: integrity constraint (FERRARI_3.GLOWNY_PANSTWO_FK) violated - parent key not found
 */
INSERT INTO glowny VALUES  
	(1,'XX');

INSERT INTO uczestnik VALUES 
	(99,999,1);

INSERT INTO stud VALUES 
	(2,199999,99);

DELETE FROM panstwo WHERE kod_iso2 = 'SK'; 
-- ORA-02292: integrity constraint (FERRARI_3.MIASTO_ZA_PANSTWO_FK) violated - child record found

DELETE FROM wyplata WHERE id_wyplaty = 1;

/* TEST CHECK
 * 
 * ORA-02290: check constraint (FERRARI_3.FKARC_6_LOV) violated
 */
INSERT INTO tra_slu VALUES 
	(99,'X');

INSERT INTO dane_osb VALUES 
	('870424319','Jan','Testowy');

INSERT INTO wyjazd VALUES 
	(9,DATE'2025-05-10',DATE'2025-05-01');

INSERT INTO wyplata VALUES 
	(9,-400.00,'EUR',FALSE,9);

INSERT INTO dane_kont_pl VALUES 
	(9,'jan.kowalski.pl','+48123456789',9);
	
/* TEST ARC
 * 
 * ORA-20223: FK BILET_TRA_SLU_FK in Table BILET violates Arc constraint on Table TRA_SLU - discriminator column typ doesn't have value 'B'
ORA-06512: at "FERRARI_3.ARC_FKARC_6_BILET", line 14
ORA-06512: at "FERRARI_3.ARC_FKARC_6_BILET", line 8
ORA-04088: error during execution of trigger 'FERRARI_3.ARC_FKARC_6_BILET'
 */
INSERT INTO bilet VALUES  
	(3,'LOT_943262');

INSERT INTO uczelnia VALUES  
	(1,'PL TEST01',1);

INSERT INTO auto VALUES 
	(1,'RQ5400RH');

INSERT INTO konf VALUES 
	(3,'La Sapienza',NULL,2);

INSERT INTO zawody VALUES 
	(5,'Central Asia Swim Series',2);