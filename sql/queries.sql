-- Read-only examples recovered from the standalone project SQL.
-- Examples 11 and 12 operate on medication lists. Some report prompts describe diagnoses instead.

-- List patient IDs and names.
SELECT PatientID, First, Last
FROM `patient`;

-- List distinct home medications.
SELECT DISTINCT Medication
FROM `patientmedications`;

-- Find high-urgency visits.
SELECT VisitID, PatientID, Urgency
FROM `visit`
WHERE Urgency = 'High';

-- Find high-urgency ambulance arrivals.
SELECT VisitID, PatientID, ArrivalMeans, Urgency
FROM `visit`
WHERE ArrivalMeans = 'Ambulance' AND Urgency = 'High';

-- Find visits with a departure other than Home.
SELECT VisitID, PatientID, Departure
FROM `visit`
WHERE NOT Departure = 'Home';

-- Find diagnoses mentioning the ankle or head.
SELECT DiagnosisID, VisitID, DiagnosisDescription
FROM `diagnosis`
WHERE DiagnosisDescription LIKE '%ankle%' OR DiagnosisDescription LIKE '%head%';

-- Sort all visits by arrival time. The original prompt says today, but this query has no date filter.
SELECT VisitID, PatientID, Arrival
FROM `visit`
ORDER BY Arrival ASC;

-- Count visits by staff ID across the dataset. The original prompt says today, but this query has no date filter.
SELECT StaffID, COUNT(*) AS VisitCount
FROM `visit`
GROUP BY StaffID
HAVING COUNT(*) > 0;

-- Join patients, visits and room assignments. The original prompt asks for the most recent visit, but the query returns all matching assignments.
SELECT `patient`.First, `patient`.Last, `visit`.VisitID, `roomassignment`.RoomID
FROM `visit`
JOIN `patient` ON `visit`.PatientID = `patient`.PatientID
JOIN `roomassignment` ON `visit`.VisitID = `roomassignment`.VisitID;

-- Combine home and emergency-room medications, removing duplicate names.
SELECT Medication AS MedName
FROM `patientmedications`
UNION
SELECT Med AS MedName
FROM `treatmentmedication`;

-- Find medication names recorded both at home and in emergency-room treatment.
SELECT DISTINCT pm.Medication
FROM `patientmedications` pm
JOIN `treatmentmedication` tm ON pm.Medication = tm.Med;

-- Find home medications absent from the treatment list. This preserves the original NOT IN semantics for NULL values.
SELECT DISTINCT Medication
FROM `patientmedications`
WHERE Medication NOT IN (
    SELECT Med
    FROM `treatmentmedication`
);
