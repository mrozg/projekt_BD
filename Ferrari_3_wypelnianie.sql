--1
INSERT INTO MIASTO_PL VALUES
	(1, 'Rzeszów'),
	(2, 'Sandomierz'),
	(3, 'Ryglice'),
	(4, 'Warszawa'),
	(5, 'Brzyska');

--2
INSERT INTO ADR_PL VALUES
	(1, 'Sokoła', 24, 2, '35-017', 1),
	(2, 'Żeromskiego', 67, NULL, '27-600', 2),
	(3, '11 Listopada', 2, NULL, '33-160', 3),
	(4, 'Szucha', 90, 10, '00-577', 4),
	(5, 'Lewakowskiego', 1, NULL, '35-125', 1),
	(6, 'Długa', 13, NULL, '27-600', 2),
	(7, NULL, 302, NULL, '38-212', 5),
	(8, 'Maczka', 7, 101, '35-208', 1);
	
--3
INSERT INTO DANE_KONT_PL VALUES
	(1,'rprevost@wsrh.edu.pl','+48223808204',1),
	(2,'186732@stud.wsrh.edu.pl',NULL,3),
	(3,'162003@stud.wsrh.edu.pl','+48857126722',2),
	(4,'10222@dok.wsrh.edu.pl','+48566647700',4),
	(5,'proba@wsrh.edu.pl','+48178750500',5),
	(6,'aklymenko@wsrh.edu.pl','+48478710100',6),
	(7,'10323@dok.wsrh.edu.pl','+48422392850',7),
	(8,'drogowcy@wsrh.edu.pl','+48451299878',8);

--4
INSERT INTO JED_POM VALUES
	(1,'Katedra Probabilistyki',5),
	(2,'Koło Naukowe Drogowców',8);

--5
INSERT INTO DANE_OSB VALUES
	('01101001000','Diana','Kowalska'),
	('55091426718','Robert','Prevost'),
	('97062085690','Marian','Kwaklewski'),
	('00222312941','Aleksandra','Kulasa'),
	('89020619971','Remigiusz','Darski'),
	('82041032864','Anna','Kłymenko');

--6
INSERT INTO OSOBA VALUES
	(1,2,'01101001000'),
	(2,1,'55091426718'),
	(3,3,'97062085690'),
	(4,4,'00222312941'),
	(5,6,'82041032864'),
	(6,7,'89020619971');

--7
INSERT INTO DYSCYP VALUES
	(1,'matematyka'),
	(2,'nauki chemiczne'),
	(3,'interdyscyplinarne');

--8
INSERT INTO KIERUNKI VALUES
	(1,'matematyka',1),
	(2,'inżynieria chemiczna',2);

--9
INSERT INTO ROK_STUD VALUES
	(1,'I stopnia',3,2),
	(2,'II stopnia',2,1);

--10
INSERT INTO STUD VALUES
	(1,186732,1),
	(3,162003,2);

--11
INSERT INTO PHD VALUES
	(10222,4,3),
	(10323,4,1);

--12
INSERT INTO DR VALUES
	(4,10222),
	(6,10323);

--13
INSERT INTO AKTA VALUES
	(1,'profesor',DATE'2023-04-18'),
	(2,NULL,DATE'2010-12-12');

--14
INSERT INTO PRAC VALUES
	(2,1),
	(5,2);

--15
INSERT INTO WYJAZD VALUES
	(1,DATE'2025-04-13',DATE'2025-04-20'),
	(2,DATE'2020-01-01',DATE'2020-01-15'),
	(3,DATE'2024-11-07',DATE'2024-11-10'),
	(4,DATE'2024-11-28',DATE'2024-12-14'),
	(5,DATE'2026-02-05',DATE'2026-04-05');

--16
INSERT INTO WSPRPA VALUES
	(1,1),
	(2,4);

--17
INSERT INTO UCZESTNIK VALUES
	(1,4,1),
	(2,3,2),
	(3,2,3),
	(4,1,4),
	(5,1,5),
	(6,5,5);

--18
INSERT INTO ZMIANA VALUES
	(1,DATE'2025-04-27',1),
	(2,DATE'2025-05-01',1);

--19
INSERT INTO WYPLATA VALUES
	(1,3000.00,'PLN',TRUE,5),
	(2,400.00,'EUR',FALSE,6);

--20
INSERT INTO ZAL VALUES
	(1000.00,TRUE,1),
	(100.00,TRUE,2);

--21
INSERT INTO UBEZP VALUES
	(1,'0032487612','HDI'),
	(2,'342986210982','PZU');

--22
INSERT INTO POLISA VALUES
	(1,5),
	(2,6);

--23
INSERT INTO TRA_SLU VALUES
	(1,'B'),
	(2,'B'),
	(3,'A'),
	(4,'A');

--24
INSERT INTO AUTO VALUES
	(3,'RQ5700RH'),
	(4,'RQ5400RH');

--25
INSERT INTO DANE_BILET VALUES
	('LOT_943262','Linie lotnicze LOT','Rzeszów Jasionka','Rzym Fiumincino'),
	('PKP_202210','Polskie Koleje Państwowe','Rzeszów Główny','Preszów');

--26
INSERT INTO BILET VALUES
	(1,'LOT_943262'),
	(2,'PKP_202210');

--27
INSERT INTO PRZEWOZ VALUES
	(1,3),
	(2,4),
	(3,5),
	(4,1);

--28
INSERT INTO PANSTWO VALUES
	('IT','Włochy',FALSE),
	('SK','Słowacja',FALSE),
	('AZ','Azerbejdżan',TRUE),
	('UZ','Uzbekistan',FALSE);

--29
INSERT INTO GLOWNY VALUES
	(3,'IT'),
	(4,'SK'),
	(1,'SK'),
	(2,'SK'),
	(5,'AZ'),
	(5,'IT');

--30
INSERT INTO MIASTO_ZA VALUES
	(1,'Rzym','IT'),
	(2,'Baku','AZ'),
	(3,'Preszów','SK'),
	(4,'Bratysława','SK'),
	(5,'Taszkent','UZ');

--31
INSERT INTO ADR_ZA VALUES
	(1,'Pri smaltovni',6066,'851 01',4),
	(2,'Rumanova',5719,'080 01',3),
	(3,'Xətai prospekti',92,'1001',2),
	(4,'Gulobod kochasi',14,'100000',5),
	(5,'Via di Mostacciano',4,'00127',1),
	(6,'Via Venezuela',8,'00196',1);

--32
INSERT INTO DANE_KONT_ZA VALUES
	(1,'probstat@pres.edu.sk','+421901770729',1),
	(2,'bs@sport.sk','+421517563110',2),
	(3,'contact@bdu.edu.az','+994125988880',3),
	(4,'cass@lom.uz','+998712149929',4),
	(5,'foro@universita.eu','+3906469150215',5),
	(6,'iscrizione@cdc.edu.it','+390665937275',6);

--33
INSERT INTO PLA_PRZY VALUES
	(1,'K','ProbStatCon',2),
	(2,'Z','Boxerský Šampionát',1),
	(3,'U','Bakı Dövlət Universiteti',3),
	(4,'Z','Central Asia Swim Series',4),
	(5,'U','Foro Italico',5),
	(6,'K','Conferenza di Chimica',6);

--34
INSERT INTO LOKACJA VALUES
	(3,6),
	(4,1),
	(1,1),
	(2,2),
	(5,3),
	(5,5);

--35
INSERT INTO KONF VALUES
	(1,'Matematická Asociácia','24982103',1),
	(6,'La Sapienza',NULL,2);

--36
INSERT INTO UCZELNIA VALUES
	(3,NULL,TRUE),
	(5,'I ROMA05',FALSE);

--37
INSERT INTO SPORT VALUES
	(1,'boks'),
	(2,'pływanie');

--38
INSERT INTO ZAWODY VALUES
	(2,'Univerzita Komenského',1),
	(4,'Central Asia Swim Series',2);