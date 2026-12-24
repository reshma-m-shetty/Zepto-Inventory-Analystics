select patient_id, appointment_date
from (
    select patient_id, appointment_date,
    lag(appointment_date) over(partition by patient_id order by appointment_date) as prev_date
    from appointments
) t
where datediff(appointment_date, prev_date) = 1;


select d.first_name,
count(a.appointment_id) as total,
rank() over(order by count(a.appointment_id) desc) as rank_position
from doctors d
join appointments a on d.doctor_id = a.doctor_id
group by d.first_name;

select dayname(appointment_date) as day, count(*) as total
from appointments
group by day
order by total desc
limit 1;

select d.first_name, count(a.appointment_id) as total_appointments
from doctors d
join appointments a on d.doctor_id = a.doctor_id
group by d.first_name
order by total_appointments desc
limit 1;

select sum(amount) as total_revenzepto_dataue
from billing
where payment_status = 'paid';

select count(*) as total_patients from patients;