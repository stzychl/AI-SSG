




-->a)
SELECT * FROM Patients
WHERE (Disease='Asthma' OR 'Diabetes') AND (Age BETWEEN 25 AND 60)
AND Status='Pending' AND DischargeDate is NULL;

-->b)
SELECT PatientName as Patient, BillAmount as Outstanding_Amount 
FROM Patients 
WHERE Status='Pending'
ORDER BY BillAmount DESC
LIMIT 3;

-->c)
SELECT SUM(BillAmount) as TotalPendingAmount, AVG(BillAmount) AS AvgPendingAmount,
MAX(BillAmount) AS MaxPendingAmount, COUNT(*) FROM Patients
WHERE Status='Pending';

-->d)
SELECT * FROM Patients
WHERE PatientName IS LIKE '_a%'AND
(Disease!='Fever' OR Disease!='Asthma')
ORDER BY Age DESC;

-->e)
UPDATE TABLE Patients SET BillAmount = BillAmount - ((15/100)*BillAmount)
WHERE Age>=60 AND Status='Pending' AND DischargeDate IS NULL;

-->f)
INSERT INTO Patients (PatientID, PatientName, Age, Disease, BillAmount, Status, DischargeDate)
VALUES (211,'Nandhini',42,'Diabetes',32000,'Pending','NULL');

SELECT * FROM Patients
WHERE Status='Pending'
ORDER BY BillAmount DESC;