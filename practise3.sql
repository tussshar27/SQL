https://www.sql-practice.com/

1. Show unique birth years from patients and order them by ascending.
select distinct year(birth_date) 
from patients 
order by birth_date;

2. Show unique first names from the patients table which only occurs once in the list.
For example, if two or more people are named 'John' in the first_name column then dont include their name in the output list. If only 1 person is named 'Leo' then include them in the output.
select first_name
from patients
group by first_name
having count(first_name) = 1;

3. Show patient_id and first_name from patients where their first_name start and ends with 's' and is at least 6 characters long.
select patient_id, first_name
from patients
where first_name like 's_ _ _ _%s';  -- ' ' is given for readability, while running remove it.

select patient_id, first_name
from patients
where first_name like 's%s'
and len(first_name) >= 6;

4. Show patient_id, first_name, last_name from patients whos diagnosis is 'Dementia'.
Primary diagnosis is stored in the admissions table.
select p.patient_id, p.first_name, p.last_name
from patients p
inner join admissions a
on p.patient_id = a.patient_id
where diagnosis = 'Dementia';

SELECT
  patient_id,
  first_name,
  last_name
FROM patients
WHERE patient_id IN (
    SELECT patient_id
    FROM admissions
    WHERE diagnosis = 'Dementia'
  );

5. Display every patients first_name. Order the list by the length of each name and then by alphabetically. 
select first_name
from patients
order by len(first_name), first_name;

6. Show the total amount of male patients and the total amount of female patients in the patients table. Display the two results in the same row.
select count(case when gender='M' then 1 end) as m_count
, count(case when gender='F' then 1 end) as f_count
from patients;

SELECT 
  (SELECT count(*) FROM patients WHERE gender='M') AS male_count, 
  (SELECT count(*) FROM patients WHERE gender='F') AS female_count;

7. Show first and last name, allergies from patients which have allergies to either 'Penicillin' or 'Morphine'. Show results ordered ascending by allergies then by first_name then by last_name.
select first_name, last_name, allergies 
from patients
where allergies in ('Penicillin', 'Morphine')
order by allergies, first_name, last_name;

8. Show patient_id, diagnosis from admissions. Find patients admitted multiple times for the same diagnosis.
select a.patient_id, a.diagnosis
from admissions a
inner join patients p
on a.patient_id=p.patient_id
group by a.patient_id, a.diagnosis
having count(*) > 1;

9. Show the city and the total number of patients in the city. Order from most to least patients and then by city name ascending.
select city, count(patient_id) as total_patients
from patients
group by city
order by count(patient_id) desc, city asc;

10. Show first name, last name and role of every person that is either patient or doctor. The roles are either "Patient" or "Doctor".
select first_name, last_name, 'patient' as role from patients
union all
select first_name, last_name, 'doctor' as role from doctors;

11. Show all allergies ordered by popularity. Remove NULL values from query.
select allergies, count(allergies) as total_diagnosis
from patients
where allergies is not null
group by allergies
order by count(allergies) desc;

12. Show all patients first_name, last_name, and birth_date who were born in the 1970s decade. Sort the list starting from the earliest birth_date.
select first_name, last_name, birth_date
from patients
where year(birth_date) between 1970 and 1979
order by birth_date;
  
13. We want to display each patients full name in a single column. Their last_name in all upper letters must appear first, then first_name in all lower case letters. Separate the last_name and first_name with a comma. Order the list by the first_name in decending order
EX: SMITH,jane
select concat(upper(last_name),',',lower(first_name)) as new_name_format
from patients
order by first_name desc;

select upper(last_name) || ',' || lower(first_name) as new_name_format
from patients
order by first_name desc;

14. Show the province_id(s), sum of height; where the total sum of its patients heights is greater than or equal to 7,000.
select province_id, sum(height) as sum_height
from patients
group by province_id
having sum(height) >= 7000;

15. Show the difference between the largest weight and smallest weight for patients with the last name 'Maroni'
select max(weight) - min(weight) as weight_delta
from patients
where last_name = 'Maroni';

16. Show all of the days of the month (1-31) and how many admission_dates occurred on that day. Sort by the day with most admissions to least admissions.
select day(admission_date) as day_number, count(1) as number_of_admissions
from admissions
group by day(admission_date)
order by number_of_admissions desc;

17. Show all columns for patient_id 542 most recent admission_date.
select *
from admissions
where patient_id=542
order by admission_date desc
limit 1;
  
18. Show patient_id, attending_doctor_id, and diagnosis for admissions that match one of the two criteria:
1. patient_id is an odd number and attending_doctor_id is either 1, 5, or 19.
2. attending_doctor_id contains a 2 and the length of patient_id is 3 characters.
select patient_id, attending_doctor_id, diagnosis
from admissions
where (patient_id % 2 <> 0 and attending_doctor_id in (1,5,19))
or
(cast(attending_doctor_id as varchar(20)) like '%2%' and len(patient_id)=3);

19. Show first_name, last_name, and the total number of admissions attended for each doctor.
Every admission has been attended by a doctor.
select first_name, last_name, count(*) as admissions_total
from doctors d
inner join admissions a on d.doctor_id=a.attending_doctor_id
group by attending_doctor_id;

20. For each doctor, display their id, full name, and the first and last admission date they attended.
select d.doctor_id, d.first_name || ' ' || d.last_name as full_name,
min(admission_date) as first_admission_date, max(admission_date) as last_admission_date
from doctors d
inner join admissions a
on d.doctor_id=a.attending_doctor_id
group by d.doctor_id, d.first_name || d.last_name;

21. Display the total amount of patients for each province. Order by descending.
select province_name, count(*) as patient_count
from province_names p1
inner join patients p2
on p1.province_id=p2.province_id
group by province_name
order by patient_count desc;

22. For every admission, display the patient's full name, their admission diagnosis, and their doctor's full name who diagnosed their problem.
SELECT p.first_name || ' ' || p.last_name as patient_name, a.diagnosis, d.first_name || ' ' || d.last_name as doctor_name
FROM patients p
inner join admissions a on p.patient_id = a.patient_id
inner join doctors d on a.attending_doctor_id = d.doctor_id;

23. display the first name, last name and number of duplicate patients based on their first name and last name.
Ex: A patient with an identical name can be considered a duplicate.
SELECT p.first_name , p.last_name, count(*) as num_of_duplicates
FROM patients p
group by p.first_name, p.last_name
having count(*) > 1;

24. Display patient full name,
height in the units feet rounded to 1 decimal,
weight in the unit pounds rounded to 0 decimals,
birth_date,
gender non abbreviated.
Convert CM to feet by dividing by 30.48.
Convert KG to pounds by multiplying by 2.205.
SELECT p.first_name || ' ' || p.last_name as patient_name,
round(p.height/30.48,1) as 'height "Feet"',
round(p.weight*2.205,0) as 'weight "Pound"',
p.birth_date,
case 
when p.gender = 'M' 
then 'MALE' 
ELSE 'FEMALE' END as gender_type
FROM patients p;

25. Show patient_id, first_name, last_name from patients whose does not have any records in the admissions table. (Their patient_id does not exist in any admissions.patient_id rows.)
SELECT p.patient_id, p.first_name , p.last_name 
FROM patients p
left join admissions a on p.patient_id = a.patient_id
where a.patient_id is null;

26. Display a single row with max_visits, min_visits, average_visits where the maximum, minimum and average number of admissions per day is calculated. Average is rounded to 2 decimal places.
with A1 as (
select admission_date, count(*) as admission_count
from admissions
group by admission_date
)
select max(admission_count) as max_visits,
min(admission_count) as min_visits,
round(avg(admission_count),2) as average_visits
from A1;

27. Display every patient that has at least one admission and show their most recent admission along with the patient and doctor full name.
with a1 as (
select p.first_name || ' ' || p.last_name as patient_name,
a.admission_date, d.first_name || ' ' || d.last_name as doctor_name,
row_number() over(partition by p.patient_id order by a.admission_date desc) as rn
from patients p
inner join admissions a on p.patient_id = a.patient_id
inner join doctors d on a.attending_doctor_id = d.doctor_id
)
select patient_name, admission_date, doctor_name
from a1 
where rn = 1;

ALTERNATIVE:
IMPORTANT: CORRELATED SUBQUERY CONCEPT
SELECT 
    p.first_name || ' ' || p.last_name AS patient_name,
    a.admission_date,
    d.first_name || ' ' || d.last_name AS doctor_name
FROM patients p
JOIN admissions a ON p.patient_id = a.patient_id
JOIN doctors d ON a.attending_doctor_id = d.doctor_id
WHERE a.admission_date = (
    SELECT MAX(a2.admission_date)
    FROM admissions a2
    WHERE a2.patient_id = p.patient_id
);

ALTERNATIVE:
WITH latest_admissions AS (
    SELECT
        p.patient_id,
        p.first_name || ' ' || p.last_name AS patient_name,
        a.admission_date,
        d.first_name || ' ' || d.last_name AS doctor_name,

        ROW_NUMBER() OVER (
            PARTITION BY p.patient_id
            ORDER BY a.admission_date DESC
        ) AS rn

    FROM patients p
    JOIN admissions a
        ON p.patient_id = a.patient_id
    JOIN doctors d
        ON a.attending_doctor_id = d.doctor_id
)

SELECT
    patient_id,
    patient_name,
    admission_date,
    doctor_name
FROM latest_admissions
WHERE rn = 1;

EXTRA:
Find departments having more than 1 employee.
SELECT *
FROM Department d
WHERE (
    SELECT COUNT(*)
    FROM Employee e
    WHERE e.department = d.department
) > 1;

ALTERNATIVE:
SELECT * 
FROM department 
where dept_id in (
select dept_id
from employee 
group by dept_id
having count(*) > 1
);













