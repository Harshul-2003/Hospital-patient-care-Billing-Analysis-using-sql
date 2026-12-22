create database Hospital_Analysis;
use Hospital_Analysis;

create table Patient(
Patient_ID Varchar(10) Primary key,
Patient_Name Varchar(100),
Patient_Gender char(1),
Age Int,
Phone_No varchar(20),
Address Varchar(200));

Create Table Doctor(
Doctor_ID Varchar(10) Primary key,
Doctor_Name varchar(100) Not Null);

create table Appointments(
Appointment_ID varchar(10) primary key,
Patient_id Varchar(10),
Doctor_id Varchar(10),
Appointment_Date Date,
Appointment_Time time,
Reason_For_Visit Varchar(50),
Status varchar(20));

Alter table Appointments
Add constraint fk_appointments_patient
foreign key (Patient_id) references Patient(Patient_ID),   -- to Patient table FK
Add constraint fk_appointments_doctor
foreign key (Doctor_id) references Doctor(Doctor_ID);      -- to Doctor table Fk


create table Treatments(
Treatment_ID Varchar(10) Primary Key,
Appointment_ID Varchar(10),                                -- to Appointment table FK
Treatment_Type varchar(50),
Description varchar(100),
Cost decimal(10,2),
Treatment_Date Date,

Foreign key(Appointment_ID)
References Appointments(Appointment_ID));

Create Table Billing(
Bill_ID varchar(10) primary key,
Patient_id varchar(10),
Treatment_id varchar(10),                                  --  to treatments table FK
Bill_date Date,
Amount Decimal(10,2),
Payment_Method Varchar(30) ,
Payment_Status Varchar(30),

foreign key(Treatment_ID)
references Treatments(Treatment_ID));

Show tables;
select * from patient;
select * from Doctor;
select * from APPointments;
select * from BilLing;
select * from tReatments;

INSERT INTO Patient (
  Patient_ID, Patient_Name, Patient_Gender, Age,Phone_No, Address
) VALUES
  ('P001', 'Adeesh', 'M', 28, '9811402918', '14 Clement Town, Dehradun'),
  ('P002', 'Aditya', 'M', 35, '9837158204', '27 Prem Nagar, Dehradun'),
  ('P003', 'Akansha', 'F', 26, '9760491325', '8 Vikas Nagar, Dehradun'),
  ('P004', 'Akshara', 'F', 31, '9897236419', '52 Railway Station Road, Dehradun'),
  ('P005', 'Aman', 'M', 42, '9412873056', '19 Race Course, Dehradun'),
  ('P006', 'Ankit', 'M', 29, '9811920471', '33 Rajpur Road, Dehradun'),
  ('P007', 'Arnav', 'M', 24, '9758310692', '41 Nehru Colony, Dehradun'),
  ('P008', 'Aryan', 'M', 33, '9837649103', '11 Civil Lines, Dehradun'),
  ('P009', 'Bhakti', 'F', 39, '9897501824', '65 Vasant Vihar, Dehradun'),
  ('P010', 'Bhanu', 'M', 47, '9412059387', '23 Jakhan, Dehradun'),
  ('P011', 'Bharati', 'F', 44, '9811638290', '78 GMS Road, Dehradun'),
  ('P012', 'Bhuvneshwar', 'M', 50, '9760124758', '9 Ballupur, Dehradun'),
  ('P013', 'Chinmay', 'M', 27, '9897842165', '46 Chakrata Road, Dehradun'),
  ('P014', 'Dhruti', 'F', 30, '9412390712', '17 Dalanwala, Dehradun'),
  ('P015', 'Dhruv', 'M', 36, '9837016549', '84 Karanpur, Dehradun'),
  ('P016', 'Divya', 'F', 25, '9758764321', '31 Survey Chowk, Dehradun'),
  ('P017', 'Ganesh', 'M', 49, '9811285934', '59 Subhash Nagar, Dehradun'),
  ('P018', 'Gracy', 'F', 32, '9760938172', '22 Patel Nagar, Dehradun'),
  ('P019', 'Harsh', 'M', 40, '9897153086', '90 Old Mussoorie Road, Dehradun'),
  ('P020', 'Harsha', 'F', 28, '9412641805', '12 Indiranagar, Dehradun'),
  ('P021', 'Harshdeep', 'M', 34, '9837492617', '67 Sahastradhara Road, Dehradun'),
  ('P022', 'Harshul', 'M', 26, '9758209438', '36 Turner Road, Dehradun'),
  ('P023', 'Hema', 'F', 51, '9811754109', '5 Kaulagarh Road, Dehradun'),
  ('P024', 'Isha', 'F', 29, '9760387561', '73 Shimla Bypass, Dehradun'),
  ('P025', 'Ishika', 'F', 24, '9897620943', '29 Clock Tower, Dehradun'),
  ('P026', 'Ishwar', 'M', 46, '9412918274', '81 Mohkampur, Dehradun'),
  ('P027', 'Janamjay', 'M', 38, '9837835012', '16 Balliwala, Dehradun'),
  ('P028', 'Janvi', 'F', 27, '9758541296', '48 Astley Hall, Dehradun'),
  ('P029', 'Kamal', 'M', 43, '9811067385', '94 EC Road, Dehradun'),
  ('P030', 'Madhu', 'F', 48, '9760712490', '21 Haridwar Bypass, Dehradun'),
  ('P031', 'Narendra', 'M', 52, '9897394851', '63 Kargi Chowk, Dehradun'),
  ('P032', 'Neha', 'F', 33, '9412483169', '39 Sewla Kalan, Dehradun'),
  ('P033', 'Ojal', 'F', 25, '9837271904', '75 Transport Nagar, Dehradun'),
  ('P034', 'Pradeep', 'M', 45, '9758983017', '10 Banjarawala, Dehradun'),
  ('P035', 'Praval', 'M', 31, '9811519263', '54 Mothrowala, Dehradun'),
  ('P036', 'Priya', 'F', 37, '9760160842', '87 Paltan Bazaar, Dehradun'),
  ('P037', 'Pushpa', 'F', 50, '9897976528', '26 Kanwali Road, Dehradun'),
  ('P038', 'Rahul', 'M', 30, '9412725401', '61 Niranjanpur, Dehradun'),
  ('P039', 'Rajender', 'M', 49, '9837564780', '18 Cantt Road, Dehradun'),
  ('P040', 'Rajesh', 'M', 41, '9758372654', '70 Dehrakhas, Dehradun'),
  ('P041', 'Rohit', 'M', 35, '9811841927', '34 Badowala, Dehradun'),
  ('P042', 'Roshan', 'M', 29, '9760509316', '89 Raipur Road, Dehradun'),
  ('P043', 'Sachin', 'M', 44, '9897287104', '43 Saharanpur Road, Dehradun'),
  ('P044', 'Shikhar', 'M', 38, '9412136845', '96 ISBT Road, Dehradun'),
  ('P045', 'Sweety', 'F', 26, '9837690231', '7 Clement Town, Dehradun'),
  ('P046', 'Vasudha', 'F', 34, '9758618579', '50 Prem Nagar, Dehradun'),
  ('P047', 'Vikas', 'M', 40, '9811334608', '25 Vikas Nagar, Dehradun'),
  ('P048', 'Virat', 'M', 36, '9760845723', '68 Railway Station Road, Dehradun'),
  ('P049', 'Yashwini', 'F', 27, '9897451298', '15 Race Course, Dehradun'),
  ('P050', 'Zibran', 'M', 32, '9412598034', '82 Rajpur Road, Dehradun');
  
  INSERT INTO Doctor (Doctor_ID, Doctor_Name) VALUES
  ('D001', 'Khushi Butola'),
  ('D002', 'Isha Malik'),
  ('D003', 'Naresh Trehan'),
  ('D004', 'Ashok Seth'),
  ('D005', 'Randeep Guleria'),
  ('D006', 'Sushruta bhardwaj'),
  ('D007', 'Nasir khan'),
  ('D008', 'Padmanabham Suri'),
  ('D009', 'Ajeet Rathord'),
  ('D010', 'Aastha Thakur');
  
INSERT INTO Appointments (
  Appointment_ID, Patient_id, Doctor_id, Appointment_Date, Appointment_Time, Reason_For_Visit, Status
) VALUES
  ('A001', 'P011', 'D002', '2023-08-09', '09:00:00', 'Consultation', 'Completed'),
  ('A002', 'P019', 'D005', '2023-06-09', '11:30:00', 'Emergency', 'Completed'),
  ('A003', 'P048', 'D004', '2023-06-28', '08:00:00', 'Consultation', 'Cancelled'),
  ('A004', 'P025', 'D006', '2023-09-01', '09:15:00', 'Consultation', 'Cancelled'),
  ('A005', 'P040', 'D003', '2023-07-06', '12:45:00', 'Emergency', 'No-show'),
  ('A006', 'P045', 'D006', '2023-06-19', '16:15:00', 'Checkup', 'Scheduled'),
  ('A007', 'P001', 'D007', '2023-04-09', '10:30:00', 'Consultation', 'Scheduled'),
  ('A008', 'P016', 'D010', '2023-05-24', '08:45:00', 'Consultation', 'Cancelled'),
  ('A009', 'P039', 'D010', '2023-03-05', '13:45:00', 'Follow-up', 'Scheduled'),
  ('A010', 'P005', 'D003', '2023-01-13', '15:30:00', 'Therapy', 'Completed'),
  ('A011', 'P022', 'D007', '2023-11-12', '16:00:00', 'Checkup', 'No-show'),
  ('A012', 'P029', 'D003', '2023-05-07', '10:00:00', 'Follow-up', 'Completed'),
  ('A013', 'P003', 'D002', '2023-08-16', '12:00:00', 'Emergency', 'Scheduled'),
  ('A014', 'P012', 'D010', '2023-05-25', '10:30:00', 'Emergency', 'Cancelled'),
  ('A015', 'P026', 'D004', '2023-01-15', '17:15:00', 'Consultation', 'No-show'),
  ('A016', 'P016', 'D008', '2023-06-30', '11:00:00', 'Consultation', 'Scheduled'),
  ('A017', 'P037', 'D009', '2023-07-11', '17:00:00', 'Emergency', 'Scheduled'),
  ('A018', 'P022', 'D007', '2023-11-14', '09:45:00', 'Consultation', 'Cancelled'),
  ('A019', 'P029', 'D001', '2023-02-06', '15:30:00', 'Checkup', 'Cancelled'),
  ('A020', 'P014', 'D003', '2023-12-05', '15:15:00', 'Consultation', 'Completed'),
  ('A021', 'P028', 'D009', '2023-04-24', '10:00:00', 'Therapy', 'No-show'),
  ('A022', 'P005', 'D001', '2023-11-14', '13:00:00', 'Consultation', 'No-show'),
  ('A023', 'P047', 'D009', '2023-05-09', '14:30:00', 'Follow-up', 'Cancelled'),
  ('A024', 'P049', 'D008', '2023-06-21', '08:00:00', 'Checkup', 'Completed'),
  ('A025', 'P030', 'D001', '2023-02-25', '08:00:00', 'Follow-up', 'No-show'),
  ('A026', 'P046', 'D006', '2023-03-17', '14:15:00', 'Follow-up', 'Cancelled'),
  ('A027', 'P008', 'D002', '2023-03-22', '09:30:00', 'Consultation', 'Completed'),
  ('A028', 'P017', 'D004', '2023-04-04', '11:15:00', 'Checkup', 'Scheduled'),
  ('A029', 'P033', 'D007', '2023-04-18', '14:00:00', 'Therapy', 'Completed'),
  ('A030', 'P002', 'D005', '2023-05-03', '16:30:00', 'Emergency', 'No-show'),
  ('A031', 'P041', 'D009', '2023-05-19', '08:30:00', 'Follow-up', 'Completed'),
  ('A032', 'P010', 'D001', '2023-06-04', '10:45:00', 'Consultation', 'Cancelled'),
  ('A033', 'P024', 'D008', '2023-06-15', '13:15:00', 'Checkup', 'Scheduled'),
  ('A034', 'P035', 'D003', '2023-07-02', '15:00:00', 'Therapy', 'Completed'),
  ('A035', 'P007', 'D006', '2023-07-19', '09:00:00', 'Follow-up', 'No-show'),
  ('A036', 'P043', 'D010', '2023-08-03', '11:45:00', 'Emergency', 'Completed'),
  ('A037', 'P013', 'D002', '2023-08-21', '14:30:00', 'Consultation', 'Scheduled'),
  ('A038', 'P031', 'D004', '2023-09-07', '16:00:00', 'Checkup', 'Cancelled'),
  ('A039', 'P004', 'D007', '2023-09-20', '08:15:00', 'Follow-up', 'Completed'),
  ('A040', 'P027', 'D005', '2023-10-05', '10:15:00', 'Therapy', 'Scheduled'),
  ('A041', 'P038', 'D009', '2023-10-18', '12:30:00', 'Consultation', 'No-show'),
  ('A042', 'P006', 'D001', '2023-11-01', '15:45:00', 'Emergency', 'Completed'),
  ('A043', 'P020', 'D008', '2023-11-09', '09:45:00', 'Checkup', 'Cancelled'),
  ('A044', 'P034', 'D003', '2023-11-22', '11:00:00', 'Follow-up', 'Completed'),
  ('A045', 'P015', 'D006', '2023-12-01', '13:30:00', 'Consultation', 'Scheduled'),
  ('A046', 'P042', 'D010', '2023-12-10', '15:00:00', 'Therapy', 'No-show'),
  ('A047', 'P009', 'D002', '2023-12-14', '08:30:00', 'Checkup', 'Completed'),
  ('A048', 'P023', 'D004', '2023-12-18', '10:45:00', 'Emergency', 'Cancelled'),
  ('A049', 'P036', 'D007', '2023-12-21', '14:15:00', 'Follow-up', 'Completed'),
  ('A050', 'P044', 'D005', '2023-12-28', '16:15:00', 'Consultation', 'Scheduled');
  
  
  INSERT INTO Treatments (
  Treatment_ID, Appointment_ID, Treatment_Type, Description, Cost, Treatment_Date
) VALUES
  ('T001', 'A001', 'Chemotherapy', 'Basic screening', 3941.97, '2023-08-09'),
  ('T002', 'A002', 'MRI', 'Advanced protocol', 4158.44, '2023-06-09'),
  ('T003', 'A003', 'MRI', 'Standard procedure', 3731.55, '2023-06-28'),
  ('T004', 'A004', 'MRI', 'Basic screening', 4799.86, '2023-09-01'),
  ('T005', 'A005', 'ECG', 'Standard procedure', 582.05, '2023-07-06'),
  ('T006', 'A006', 'Chemotherapy', 'Standard procedure', 1381.00, '2023-06-19'),
  ('T007', 'A007', 'Chemotherapy', 'Advanced protocol', 534.03, '2023-04-09'),
  ('T008', 'A008', 'Physiotherapy', 'Basic screening', 3413.64, '2023-05-24'),
  ('T009', 'A009', 'Physiotherapy', 'Standard procedure', 4541.14, '2023-03-05'),
  ('T010', 'A010', 'Physiotherapy', 'Standard procedure', 1595.67, '2023-01-13'),
  ('T011', 'A011', 'MRI', 'Basic screening', 4671.66, '2023-11-12'),
  ('T012', 'A012', 'Chemotherapy', 'Standard procedure', 771.20, '2023-05-07'),
  ('T013', 'A013', 'MRI', 'Standard procedure', 4704.96, '2023-08-16'),
  ('T014', 'A014', 'ECG', 'Basic screening', 2082.30, '2023-05-25'),
  ('T015', 'A015', 'Physiotherapy', 'Basic screening', 956.39, '2023-01-15'),
  ('T016', 'A016', 'MRI', 'Basic screening', 2686.42, '2023-06-30'),
  ('T017', 'A017', 'MRI', 'Basic screening', 1655.49, '2023-07-11'),
  ('T018', 'A018', 'ECG', 'Advanced protocol', 1781.93, '2023-11-14'),
  ('T019', 'A019', 'X-Ray', 'Basic screening', 1882.80, '2023-02-06'),
  ('T020', 'A020', 'Chemotherapy', 'Advanced protocol', 4113.62, '2023-12-05'),
  ('T021', 'A021', 'X-Ray', 'Advanced protocol', 2926.23, '2023-04-24'),
  ('T022', 'A022', 'Physiotherapy', 'Advanced protocol', 1900.88, '2023-11-14'),
  ('T023', 'A023', 'MRI', 'Standard procedure', 3246.50, '2023-05-09'),
  ('T024', 'A024', 'ECG', 'Advanced protocol', 3722.68, '2023-06-21'),
  ('T025', 'A025', 'Physiotherapy', 'Basic screening', 1726.81, '2023-02-25'),
  ('T026', 'A026', 'MRI', 'Standard procedure', 2360.97, '2023-03-17'),
  ('T027', 'A027', 'ECG', 'Basic screening', 1120.40, '2023-03-22'),
  ('T028', 'A028', 'X-Ray', 'Standard procedure', 845.75, '2023-04-04'),
  ('T029', 'A029', 'Physiotherapy', 'Advanced protocol', 2490.10, '2023-04-18'),
  ('T030', 'A030', 'Chemotherapy', 'Standard procedure', 4320.55, '2023-05-03'),
  ('T031', 'A031', 'MRI', 'Basic screening', 3185.00, '2023-05-19'),
  ('T032', 'A032', 'ECG', 'Advanced protocol', 1490.25, '2023-06-04'),
  ('T033', 'A033', 'X-Ray', 'Basic screening', 675.80, '2023-06-15'),
  ('T034', 'A034', 'Physiotherapy', 'Standard procedure', 1985.60, '2023-07-02'),
  ('T035', 'A035', 'Chemotherapy', 'Advanced protocol', 4610.30, '2023-07-19'),
  ('T036', 'A036', 'MRI', 'Standard procedure', 3890.15, '2023-08-03'),
  ('T037', 'A037', 'ECG', 'Basic screening', 920.45, '2023-08-21'),
  ('T038', 'A038', 'X-Ray', 'Advanced protocol', 1540.90, '2023-09-07'),
  ('T039', 'A039', 'Physiotherapy', 'Basic screening', 2130.70, '2023-09-20'),
  ('T040', 'A040', 'Chemotherapy', 'Standard procedure', 3550.00, '2023-10-05'),
  ('T041', 'A041', 'MRI', 'Advanced protocol', 4425.80, '2023-10-18'),
  ('T042', 'A042', 'ECG', 'Standard procedure', 1295.35, '2023-11-01'),
  ('T043', 'A043', 'X-Ray', 'Basic screening', 780.50, '2023-11-09'),
  ('T044', 'A044', 'Physiotherapy', 'Standard procedure', 1840.20, '2023-11-22'),
  ('T045', 'A045', 'Chemotherapy', 'Advanced protocol', 4890.65, '2023-12-01'),
  ('T046', 'A046', 'MRI', 'Basic screening', 2790.40, '2023-12-10'),
  ('T047', 'A047', 'ECG', 'Advanced protocol', 1640.15, '2023-12-14'),
  ('T048', 'A048', 'X-Ray', 'Standard procedure', 1105.90, '2023-12-18'),
  ('T049', 'A049', 'Physiotherapy', 'Basic screening', 2265.30, '2023-12-21'),
  ('T050', 'A050', 'MRI', 'Standard procedure', 3675.75, '2023-12-28');
  
  
  INSERT INTO Billing (
  Bill_ID, Patient_id, Treatment_id, Bill_date, Amount, Payment_Method, Payment_Status
) VALUES
  ('B001', 'P011', 'T001', '2023-08-09', 3941.97, 'Insurance', 'Paid'),
  ('B002', 'P019', 'T002', '2023-06-09', 4158.44, 'Credit Card', 'Paid'),
  ('B003', 'P048', 'T003', '2023-06-28', 3731.55, 'Insurance', 'Paid'),
  ('B004', 'P025', 'T004', '2023-09-01', 4799.86, 'Insurance', 'Failed'),
  ('B005', 'P040', 'T005', '2023-07-06', 582.05, 'Credit Card', 'Pending'),
  ('B006', 'P045', 'T006', '2023-06-19', 1381.00, 'Insurance', 'Pending'),
  ('B007', 'P001', 'T007', '2023-04-09', 534.03, 'Cash', 'Failed'),
  ('B008', 'P016', 'T008', '2023-05-24', 3413.64, 'Cash', 'Failed'),
  ('B009', 'P039', 'T009', '2023-03-05', 4541.14, 'Credit Card', 'Paid'),
  ('B010', 'P005', 'T010', '2023-01-13', 1595.67, 'Cash', 'Paid'),
  ('B011', 'P022', 'T011', '2023-11-12', 4671.66, 'Cash', 'Failed'),
  ('B012', 'P029', 'T012', '2023-05-07', 771.20, 'Insurance', 'Pending'),
  ('B013', 'P003', 'T013', '2023-08-16', 4704.96, 'Cash', 'Paid'),
  ('B014', 'P012', 'T014', '2023-05-25', 2082.30, 'Credit Card', 'Paid'),
  ('B015', 'P026', 'T015', '2023-01-15', 956.39, 'Insurance', 'Pending'),
  ('B016', 'P016', 'T016', '2023-06-30', 2686.42, 'Insurance', 'Paid'),
  ('B017', 'P037', 'T017', '2023-07-11', 1655.49, 'Credit Card', 'Pending'),
  ('B018', 'P022', 'T018', '2023-11-14', 1781.93, 'Insurance', 'Pending'),
  ('B019', 'P029', 'T019', '2023-02-06', 1882.80, 'Insurance', 'Pending'),
  ('B020', 'P014', 'T020', '2023-12-05', 4113.62, 'Credit Card', 'Failed'),
  ('B021', 'P028', 'T021', '2023-04-24', 2926.23, 'Insurance', 'Failed'),
  ('B022', 'P005', 'T022', '2023-11-14', 1900.88, 'Credit Card', 'Failed'),
  ('B023', 'P047', 'T023', '2023-05-09', 3246.50, 'Credit Card', 'Pending'),
  ('B024', 'P049', 'T024', '2023-06-21', 3722.68, 'Cash', 'Pending'),
  ('B025', 'P030', 'T025', '2023-02-25', 1726.81, 'Cash', 'Failed'),
  ('B026', 'P046', 'T026', '2023-03-17', 2360.97, 'Insurance', 'Paid'),
  ('B027', 'P008', 'T027', '2023-03-22', 1120.40, 'Credit Card', 'Paid'),
  ('B028', 'P017', 'T028', '2023-04-04', 845.75, 'Insurance', 'Pending'),
  ('B029', 'P033', 'T029', '2023-04-18', 2490.10, 'Cash', 'Paid'),
  ('B030', 'P002', 'T030', '2023-05-03', 4320.55, 'Insurance', 'Failed'),
  ('B031', 'P041', 'T031', '2023-05-19', 3185.00, 'Credit Card', 'Paid'),
  ('B032', 'P010', 'T032', '2023-06-04', 1490.25, 'Cash', 'Pending'),
  ('B033', 'P024', 'T033', '2023-06-15', 675.80, 'Insurance', 'Pending'),
  ('B034', 'P035', 'T034', '2023-07-02', 1985.60, 'Credit Card', 'Paid'),
  ('B035', 'P007', 'T035', '2023-07-19', 4610.30, 'Insurance', 'Failed'),
  ('B036', 'P043', 'T036', '2023-08-03', 3890.15, 'Credit Card', 'Paid'),
  ('B037', 'P013', 'T037', '2023-08-21', 920.45, 'Cash', 'Pending'),
  ('B038', 'P031', 'T038', '2023-09-07', 1540.90, 'Insurance', 'Failed'),
  ('B039', 'P004', 'T039', '2023-09-20', 2130.70, 'Credit Card', 'Paid'),
  ('B040', 'P027', 'T040', '2023-10-05', 3550.00, 'Insurance', 'Pending'),
  ('B041', 'P038', 'T041', '2023-10-18', 4425.80, 'Cash', 'Failed'),
  ('B042', 'P006', 'T042', '2023-11-01', 1295.35, 'Credit Card', 'Paid'),
  ('B043', 'P020', 'T043', '2023-11-09', 780.50, 'Insurance', 'Pending'),
  ('B044', 'P034', 'T044', '2023-11-22', 1840.20, 'Cash', 'Paid'),
  ('B045', 'P015', 'T045', '2023-12-01', 4890.65, 'Insurance', 'Pending'),
  ('B046', 'P042', 'T046', '2023-12-10', 2790.40, 'Credit Card', 'Failed'),
  ('B047', 'P009', 'T047', '2023-12-14', 1640.15, 'Cash', 'Paid'),
  ('B048', 'P023', 'T048', '2023-12-18', 1105.90, 'Insurance', 'Pending'),
  ('B049', 'P036', 'T049', '2023-12-21', 2265.30, 'Credit Card', 'Paid'),
  ('B050', 'P044', 'T050', '2023-12-28', 3675.75, 'Insurance', 'Pending');
  
  Show tables;
select * from patient;
select * from Doctor;
select * from Appointments;
select * from Billing;
select * from treatments;

-- Q1 APPOINTMENT ANALYSIS (Count Appointments by status)
select count(*),status
from appointments
group by status;

-- Q2 Treatment Cost Analysis ( Find Average and Highest Treatment Cost By Type)
select treatment_type,avg(cost),max(cost)
from treatments 
group by treatment_type;
-- order by avg(cost) desc;

-- Q3 Billing Analysis ( summarize billing by payment status and method)
select count(*), sum(amount),payment_status, payment_method
from billing
group by payment_status, payment_method;

-- Q4 View Appointments Alongside Their Treatments
select a.appointment_id , a.patient_id,a.status,
t.treatment_id,t.treatment_type
from appointments a
inner join treatments t
on a.appointment_id = t.appointment_id;

-- Q5 doctor appointed for patient care analysis
-- view doctor name & thier patient name with treatment type
select
p.patient_ID,
p.patient_name,
t.treatment_type,
d.doctor_name
from Appointments AS a
join Patient as p
on a.patient_id = p.patient_ID
join Doctor as d
on a.doctor_id = d.doctor_id
join Treatments AS t
on a.appointment_id =t.Appointment_id;

-- Q6doctor revenue generate analysis
-- total treatment cost per doctor
select a.doctor_id,d.doctor_name,count(t.treatment_id) as treatment_count, Sum(t.cost) As Total_cost,t.treatment_type
from appointments a
inner join treatments t
on a.appointment_id = t.appointment_id
inner join Doctor d
on a.doctor_id = d.doctor_id
group by a.doctor_id ,t.treatment_type;                                                                                                                                        

-- Q7 Patient and billing analysis
/* which  patients have Completed visits with Paid Bills,what treatment they had and how much they paid in total*/
select
a.patient_id,
p.patient_name,
a.status,
t.treatment_type,
sum(b.amount),
b.payment_status
from Appointments a
inner join treatments t
on a.appointment_id = t.appointment_id
inner join billing b
on a.patient_id = b.patient_id
inner join patient p
on a.patient_id = p.patient_id
where a.status ='Completed' and b.payment_status ='Paid'
group by a.patient_id , t.treatment_type;

-- Q8 Average cost analysis
/* which treatment types generate a total cost above the average total cost across all treatment types?*/
select treatment_typ,sum(cost),count(*)
from treatment
group by treatment_type
having sum(cost) > ( 
			select avg(type_total)
            from(
                 select sum(cost) as type_total
                 from treatment
                 group by treatment_type
				)
category);
                
-- Q9 Payment method analysis
/*which payment methods have at least 10 bills and what are their average and maximum bill amounts?*/
select payment_method, count(bill_id) , avg(amount), max(amount)
from billing
group by payment_method
having count(bill_id)>=10;

-- Q10 Doctor Completed,Cancellation & No-show rate Analysis
/* how many appointment were booked ,how many were completed ,cancelled and No-show */
select
d.doctor_id,
d.doctor_name,
a.status,
p.patient_name,
t.treatment_type
from appointments a
join doctor d 
on a.doctor_id = d.doctor_id
join patient p 
on a.patient_id = p.patient_id
join treatments t
on a.appointment_id = t.appointment_id
where a.status in('Completed','Cancelled','No-show')
order by d.doctor_id,a.status;
