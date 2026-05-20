/*
Project: Heart Disease SQL Analysis
Tools Used: MySQL
Skills: SQL, Aggregation, CASE Statements, Data Analysis
Author: Tushar
*/



-- preview all data
select*from patients_data;

-- total rows in dataset
select count(*) as total_records from patients_data;

-- first 10 rows preview
select * from patients_data limit 10;

-- average age of patients
select avg(age) as avg_age from patients_data;

-- gender distribution
select sex, count(*) as total
from patients_data
group by sex;

-- average cholesterol level
select avg(chol) as avg_chol
from patients_data
where chol is not null;

-- maximum heart rate achieved
select max(thalach) as max_heart_rate
from patients_data;

-- count of patients with heart disease (num > 0)
select count(*) as heart_cases
from patients_data
where num > 0;

-- disease distribution by chest pain type (cp)
select cp, count(*) as cases
from patients_data
group by cp
order by cases desc;

-- cholesterol vs heart disease
select num, avg(chol) as avg_chol
from patients_data
where chol is not null
group by num;

-- blood pressure vs heart disease
select num, avg(trestbps) as avg_bp
from patients_data
group by num;

-- Highest Risk Age Group
select case
        when age between 20 and 40 then '20-40'
        when age between 41 and 60 then '41-60'
        else '60+'
    end as age_group,
    count(*) as total_cases
from patients_data
where num > 0
group by age_group;

-- Male vs Female Heart Disease %.
select sex, count(*) as total,
sum(case when num > 0 then 1 else 0 end) as disease_cases
from patients_data
group by sex;

-- . Top BP Patients
select *from patients_data
order by trestbps desc
limit 5;


-- Cholesterol Category Analysis

select case
        when chol < 200 then 'Normal'
        when chol between 200 and 239 then 'Borderline'
        else 'High'
    end as chol_level,
    count(*) as patients
from patients_data
group by chol_level;


-- Insights:
-- Most heart disease cases are in age group 41-60.
-- High cholesterol patients show higher disease risk.