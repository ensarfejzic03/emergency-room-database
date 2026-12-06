# Original SQL exercises

The standalone course SQL included the following data-changing and DDL examples. The examples are provided as reference. Use a disposable copy for experimentation. Table-name casing was normalized and the example phone number was replaced with a fictional value.

## Visit, patient, and medication exercises

The original `INSERT` uses visit ID `3011`, which already exists in the recovered seed. The original `DELETE` targets medication ID `60008`, which is absent from that seed. The patient update demonstrates the audit trigger on an existing patient row.

```sql
INSERT INTO `visit` (VisitID, PatientID, Arrival, Discharge, Urgency, ArrivalMeans, Departure, StaffID)
VALUES (3011, 10001, '2025-02-14 08:00:00', '2025-02-14 10:10:00', 'Medium', 'Walk-in', 'Home', 20001);

UPDATE `patient`
SET Phone = '202-555-0199'
WHERE PatientID = 10001;

DELETE FROM `patientmedications`
WHERE PatientMedsID = 60008;
```

## Index and view exercises

The recovered schema already has a last-name index named `index_patient_last`. The exercise creates and removes a second index named `idx_patient_last`. The view exercise creates and drops `VisitSummary`.

```sql
CREATE INDEX idx_patient_last ON `patient` (Last);
DROP INDEX idx_patient_last ON `patient`;

CREATE VIEW VisitSummary AS
SELECT `visit`.VisitID, `patient`.First, `patient`.Last, `visit`.Urgency
FROM `visit`
JOIN `patient` ON `visit`.PatientID = `patient`.PatientID;

DROP VIEW VisitSummary;
```

## Column change exercise

The final-report prompt varies between changing the address length and expanding the email field. The standalone SQL changes `Email` and leaves out `NOT NULL` in its replacement column definition. The import uses the recovered `VARCHAR(100) NOT NULL` definition.

```sql
ALTER TABLE `patient` MODIFY Email VARCHAR(150);
```

The report's `CHECK` example is an exercise. The recovered schema defines no `CHECK` constraint. The procedure and trigger examples are supplied by the recovered definitions in [`sql/schema.sql`](../sql/schema.sql).
