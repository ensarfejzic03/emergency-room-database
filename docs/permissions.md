# Access control example

The original standalone SQL demonstrates creating a local demo account, granting it `SELECT` on the patient table, and revoking that privilege. The account name and password below are placeholders. Run individual steps with an account authorized to manage database users and grants in a disposable demo environment.

Create a local account and grant table-level read access. Replace the password placeholder before running the statements.

```sql
CREATE USER 'erd_demo_reader'@'localhost' IDENTIFIED BY 'REPLACE_WITH_A_UNIQUE_DEMO_PASSWORD';
GRANT SELECT ON `emergency_room_demo`.`patient` TO 'erd_demo_reader'@'localhost';
```

In a separate client session as `erd_demo_reader`, `SELECT COUNT(*) FROM emergency_room_demo.patient;` should succeed. Reading `emergency_room_demo.staff` should fail because that table has no grant in this example.

Revoke the patient-table grant from the account management session.

```sql
REVOKE SELECT ON `emergency_room_demo`.`patient` FROM 'erd_demo_reader'@'localhost';
```

Reconnect as the demo reader without selecting a default database and rerun the fully qualified patient query. It should now fail. The standard import runs only the schema and synthetic seed and does not create this account.
