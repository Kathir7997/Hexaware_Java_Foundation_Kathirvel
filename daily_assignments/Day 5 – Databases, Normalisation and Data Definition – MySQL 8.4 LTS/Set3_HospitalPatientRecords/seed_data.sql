USE hospital_records_db;
SET SQL_SAFE_UPDATES = 0;

INSERT INTO departments (department_name, floor_no) VALUES
('Cardiology', 2),
('Orthopedics', 3),
('Pediatrics', 1),
('Neurology', 4);

INSERT INTO doctors (doctor_name, department_id, license_no) VALUES
('Dr. Arvind Rao', 1, 'MED-1001'),
('Dr. Shalini Menon', 1, 'MED-1002'),
('Dr. Rajesh Kulkarni', 2, 'MED-2001'),
('Dr. Divya Sundar', 3, 'MED-3001'),
('Dr. Pranav Joshi', 4, 'MED-4001');

INSERT INTO patients (patient_name, address, phone) VALUES
('Suresh Kumar', '12 Anna Salai, Chennai', '9840100001'),
('Lakshmi Priya', '45 Indiranagar, Bengaluru', '9840100002'),
('Rohan Verma', '78 Banjara Hills, Hyderabad', '9840100003'),
('Anita George', '19 MG Road, Kochi', '9840100004'),
('Manoj Tiwari', '33 Adyar, Chennai', '9840100005');

INSERT INTO visits (patient_id, doctor_id, visit_date, diagnosis, prescription) VALUES
(1, 1, '2026-12-03', 'Mild Hypertension', 'Amlodipine 5mg daily'),
(2, 3, '2026-12-09', 'Ankle Sprain', 'Rest and Ibuprofen 400mg'),
(3, 4, '2026-11-22', 'Seasonal Fever', 'Paracetamol 500mg SOS'),
(4, 2, '2026-12-15', 'Routine ECG Check', 'Continue Vitamin D3'),
(5, 5, '2026-12-18', 'Tension Headache', 'Hydration and Naproxen');

INSERT INTO billing (visit_id, bill_amount) VALUES
(1, 1500.00),
(2, 2200.00),
(3, 950.00),
(4, 1800.00),
(5, 1400.00);

UPDATE patients SET address = '99 Velachery Main Rd, Chennai' WHERE patient_id = 1;
UPDATE billing SET status = 'PAID' WHERE visit_id IN (1, 3);

DELETE FROM billing WHERE visit_id = 3;
DELETE FROM visits WHERE visit_id = 3;

SELECT p.patient_id, p.patient_name, v.visit_date, d.doctor_name, v.diagnosis, b.bill_amount, b.status
FROM visits v
JOIN patients p ON v.patient_id = p.patient_id
JOIN doctors d ON v.doctor_id = d.doctor_id
JOIN billing b ON v.visit_id = b.visit_id
WHERE v.visit_date BETWEEN '2026-12-01' AND '2026-12-31'
ORDER BY v.visit_date;

SELECT dept.department_name, doc.doctor_name, doc.license_no
FROM doctors doc
JOIN departments dept ON doc.department_id = dept.department_id
ORDER BY dept.department_name, doc.doctor_name;

/*
output
Patients visited in December 2026 (4 rows):
  1 | Suresh Kumar  | 2026-12-03 | Dr. Arvind Rao      | Mild Hypertension | 1500.00 | PAID
  2 | Lakshmi Priya | 2026-12-09 | Dr. Rajesh Kulkarni | Ankle Sprain      | 2200.00 | OPEN
  4 | Anita George  | 2026-12-15 | Dr. Shalini Menon   | Routine ECG Check | 1800.00 | OPEN
  5 | Manoj Tiwari  | 2026-12-18 | Dr. Pranav Joshi    | Tension Headache  | 1400.00 | OPEN

Doctors by Department (5 rows):
  Cardiology  | Dr. Arvind Rao      | MED-1001
  Cardiology  | Dr. Shalini Menon   | MED-1002
  Neurology   | Dr. Pranav Joshi    | MED-4001
  Orthopedics | Dr. Rajesh Kulkarni | MED-2001
  Pediatrics  | Dr. Divya Sundar    | MED-3001

we inserted departments doctors patients visits and billing rows with safe updates turned off
we updated patient address and payment status and deleted a test visit cleanly
then we queried December patient visits and doctors grouped by department
*/
