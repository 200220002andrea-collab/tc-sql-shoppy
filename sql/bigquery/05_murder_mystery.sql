-- Consulta 1: Informe del crimen

SELECT date, type, description, city
FROM murder_mystery.crime_scene_report
WHERE date = 20180115
    AND city = 'SQL City'
    AND type = 'murder';


-- Consulta 2: Declaraciones de los testigos

SELECT p.name, i.transcript

FROM murder_mystery.person AS p

JOIN murder_mystery.interview AS i
    ON p.id = i.person_id

WHERE (
    p.address_street_name = 'Northwestern Dr'
    AND p.address_number = (
        SELECT MAX(address_number)
        FROM murder_mystery.person
        WHERE address_street_name = 'Northwestern Dr'
    )
)
OR (
    p.address_street_name = 'Franklin Ave'
    AND p.name LIKE 'Annabel%'
);


-- Consulta 3: Identificacion del culpable

SELECT DISTINCT p.name, i.transcript

FROM murder_mystery.person AS p

JOIN murder_mystery.drivers_license AS d
    ON p.license_id = d.id

JOIN murder_mystery.get_fit_now_member AS m
    ON p.id = m.person_id

JOIN murder_mystery.get_fit_now_check_in AS g
    ON g.membership_id = m.id

JOIN murder_mystery.interview AS i
    ON p.id = i.person_id

WHERE m.id LIKE '48Z%'
    AND m.membership_status = 'gold'
    AND g.check_in_date = 20180109
    AND d.plate_number LIKE '%H42W%';


-- Consulta 4: Identificacion de la responsable intelectual

SELECT
    p.name,
    COUNT(*) AS asistencias

FROM murder_mystery.person AS p

JOIN murder_mystery.drivers_license AS d
    ON p.license_id = d.id

JOIN murder_mystery.facebook_event_checkin AS f
    ON p.id = f.person_id

WHERE d.gender = 'female'
    AND d.hair_color = 'red'
    AND d.height BETWEEN 65 AND 67
    AND d.car_make = 'Tesla'
    AND d.car_model = 'Model S'
    AND f.event_name = 'SQL Symphony Concert'
    AND f.date BETWEEN 20171201 AND 20171231

GROUP BY p.id, p.name

HAVING COUNT(*) = 3;
