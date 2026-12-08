-- 1. Lista studentów na wyjazdach z kierunkiem i krajem docelowym
SELECT d.imie, d.nazwisko, s.nr_indeksu, k.kierunek, p.nazwa_panstwa, w.data_od, w.data_do
FROM osoba o
JOIN dane_osb d ON o.pesel = d.pesel
JOIN stud s ON o.id_osoby = s.id_osoby
JOIN rok_stud r ON s.id_roku = r.id_roku
JOIN kierunki k ON r.id_kierunku = k.id_kierunku 
JOIN uczestnik u ON o.id_osoby = u.id_osoby 
JOIN wyjazd w ON u.id_wyjazdu = w.id_wyjazdu 
JOIN glowny g ON w.id_wyjazdu = g.id_wyjazdu 
JOIN panstwo p ON g.kod_iso2 = p.kod_iso2;

-- 2.  Raport finansowy (wypłaty, zaliczki i kwota do dopłaty)
SELECT d.imie, d.nazwisko, w.kwota, 
	COALESCE(z.kwota_zaliczki,0) AS zaliczka,
	w.kwota - COALESCE(z.kwota_zaliczki,0) AS kwota_do_doplaty,
	w.waluta
FROM osoba o
JOIN dane_osb d ON o.pesel = d.pesel
JOIN uczestnik u ON o.id_osoby = u.id_osoby 
JOIN wyplata w ON u.id_uczestnika = w.id_uczestnika 
LEFT JOIN zal z ON w.id_wyplaty = z.id_wyplaty;

-- 3. Historia przedłużeń wyjazdów
SELECT d.imie, d.nazwisko, w.data_do AS pierwotna_data_powrotu,
	MAX(z.nowa_data) AS ostateczna_data,
	COUNT(z.id_zmiany) AS liczba_zmian
FROM osoba o
JOIN dane_osb d ON o.pesel = d.pesel 
JOIN uczestnik u ON o.id_osoby = u.id_osoby 
JOIN wyjazd w ON u.id_wyjazdu = w.id_wyjazdu 
JOIN zmiana z ON u.id_uczestnika = z.id_uczestnika
GROUP BY u.id_uczestnika, d.imie, d.nazwisko, w.data_do;

-- 4. Państwa, do których odbyły się wyjazdy i jednocześnie mają miasto w bazie
SELECT kod_iso2 FROM glowny 
INTERSECT  
SELECT kod_iso2 FROM miasto_za;

-- 5. Wyjazd, który obejmuje państwa wymagające wize
SELECT w.id_wyjazdu, w.data_od, w.data_do
FROM wyjazd w 
WHERE NOT EXISTS (
	SELECT 1
	FROM panstwo p
	WHERE p.wymagana_wiza = TRUE
		AND NOT EXISTS (
			SELECT 1 
			FROM glowny g
			WHERE g.id_wyjazdu = w.id_wyjazdu 
				AND g.kod_iso2 = p.kod_iso2));

-- 6. Najpopularniejsze kraje (odwiedzone wiecej niż raz)
SELECT p.nazwa_panstwa, COUNT(g.id_wyjazdu) AS liczba_wyjazdow
FROM panstwo p
JOIN glowny g ON p.kod_iso2 = g.kod_iso2 
GROUP BY p.kod_iso2, p.nazwa_panstwa 
HAVING COUNT(g.id_wyjazdu) > 1
ORDER BY 2 DESC;

-- 7. Statystyki czasu trwania wyjazdów (podział na rok)
SELECT 
	EXTRACT(YEAR FROM data_od) AS rok,
	ROUND(AVG(data_do - data_od),2) AS sredni_czas_dni,
	MIN(data_do - data_od) AS najkrotszy_wyjazd,
	MAX(data_do - data_od) AS najdluzszy_wyjazd
FROM wyjazd
GROUP BY EXTRACT(YEAR FROM data_od)
ORDER BY 1;

-- 8. Osoby, które nigdy nie były na wyjeździe
SELECT o.id_osoby, d.imie, d.nazwisko 
FROM osoba o
JOIN dane_osb d ON o.pesel = d.pesel 
MINUS 
SELECT o.id_osoby, d.imie, d.nazwisko
FROM uczestnik u
JOIN osoba o ON u.id_osoby = o.id_osoby
JOIN dane_osb d ON o.pesel = d.pesel;

-- 9. Dashboard kompletności wyjazdu (zestawienie uczestników i czy mają daną rzecz)
SELECT d.imie, d.nazwisko, u.id_wyjazdu,
	CASE 
		WHEN COUNT(p.id_ubezpieczenia) > 0 THEN 'Tak'
		ELSE 'Nie'
	END AS czy_ma_ubezpieczenie,
	CASE 
		WHEN COUNT(prz.id_transportu) > 0 THEN 'Tak'
		ELSE 'Nie'
	END AS czy_ma_transport,
	CASE 
		WHEN COUNT(w.id_wyplaty) > 0 THEN 'Tak'
		ELSE 'Nie'
		END AS czy_ma_wyplate,
	CASE 
		WHEN COUNT(z.id_zmiany) > 0 THEN 'Tak'
		ELSE 'Nie'
	END AS czy_przedluzal_wyjazd
FROM uczestnik u
JOIN osoba o ON u.id_osoby = o.id_osoby
JOIN dane_osb d ON o.pesel = d.pesel 
LEFT JOIN polisa p ON u.id_uczestnika = p.id_uczestnika 
LEFT JOIN przewoz prz ON u.id_uczestnika = prz.id_uczestnika 
LEFT JOIN wyplata w ON u.id_uczestnika = w.id_uczestnika 
LEFT JOIN zmiana z ON u.id_uczestnika = z.id_uczestnika 
GROUP BY u.id_uczestnika, d.imie, d.nazwisko, u.id_wyjazdu 
ORDER BY u.id_wyjazdu, d.nazwisko, d.imie;
	
-- 10. Wszystkie osoby z ich rolą i szczegółami (dla stud: kierunek, dla dr: dyscyplina, dla prac: stopien naukowy)
SELECT o.id_osoby, d.imie, d.nazwisko,
	CASE 
		WHEN s.id_osoby IS NOT NULL THEN 'Student'
		WHEN dr.id_osoby IS NOT NULL THEN 'Doktorant'
		WHEN p.id_osoby IS NOT NULL THEN 'Pracownik'
		ELSE 'Inna rola'
	END AS Rola,
	COALESCE(
		k.kierunek,
		dys.dyscyplina,
		a.stopien_naukowy,
		CASE 
			WHEN p.id_osoby IS NOT NULL THEN 'Brak stopnia'
			ELSE NULL 
		END) AS Szczegoly
FROM osoba o
JOIN dane_osb d ON o.pesel = d.pesel 
LEFT JOIN stud s ON o.id_osoby = s.id_osoby 
LEFT JOIN rok_stud r ON s.id_roku = r.id_roku 
LEFT JOIN kierunki k ON r.id_kierunku = k.id_kierunku 
LEFT JOIN dr ON o.id_osoby = dr.id_osoby 
LEFT JOIN phd ON dr.nr_legitymacji = phd.nr_legitymacji 
LEFT JOIN dyscyp dys ON phd.id_dyscypliny = dys.id_dyscypliny 
LEFT JOIN prac p ON o.id_osoby = p.id_osoby 
LEFT JOIN akta a ON p.nr_akt = a.nr_akt 
ORDER BY o.id_osoby;

-- 11. Statystyka wyjazdów według płci
SELECT  
	CASE 
		WHEN MOD(CAST(SUBSTR(d.pesel, 10, 1) AS INTEGER), 2) = 0 THEN 'Kobieta'
		ELSE 'Mężczyzna'
	END AS plec,
	COUNT(u.id_wyjazdu) AS liczba_wyjazdow
FROM dane_osb d
JOIN osoba o ON d.pesel = o.pesel 
JOIN uczestnik u ON o.id_osoby = u.id_osoby
GROUP BY
	CASE 
		WHEN MOD(CAST(SUBSTR(d.pesel, 10, 1) AS INTEGER), 2) = 0 THEN 'Kobieta'
		ELSE 'Mężczyzna'
	END;

-- 12. Podział kont według domeny email
SELECT typ, 
	SUBSTR(email, INSTR(email, '@') + 1) AS domena,
	CASE SUBSTR(email, INSTR(email, '@') + 1)
		WHEN 'stud.wsrh.edu.pl' THEN 'Studencki'
		WHEN 'dok.wsrh.edu.pl' THEN 'Doktorancki'
		WHEN 'wsrh.edu.pl' THEN 'Pracowniczy/jednostki'
		ELSE 'Inny'
	END AS rodzaj,
	COUNT(*) AS liczba_kont
FROM (
	SELECT email, 'krajowy' AS typ 
	FROM dane_kont_pl
	UNION ALL 
	SELECT email, 'zagraniczny' AS typ 
	FROM dane_kont_za
)
GROUP BY typ, 
	SUBSTR(email, INSTR(email, '@') + 1)
ORDER BY 1,4 DESC;
	
