# Hospital Management Database

A relational database built in MySQL to model core hospital operations; patients, staff, clinical encounters, and billing. The goal was to design something close to a real operational system: proper normalization, enforced business rules at the database level, and reporting logic built in rather than left to the application layer.

<p align="center">
    <img src=Assets/ER_Diagram.png />
    <br>
    <i>ER Diagram</i>
</p>


## Schema overview

15+ related tables covering:
- **Staff & departments** — employees, with doctors and staff modeled as subtypes
- **Patients & encounters** — appointments and admissions, both modeled as subtypes of a shared encounter entity
- **Clinical workflows** — prescriptions, lab orders, lab results
- **Billing** — itemized bills tied back to room fees, prescriptions, and lab charges

### Subtyping (ISA relationships)

Two entities split naturally into subtypes:
- **Employee** → Doctor / Staff
- **Encounter** → Appointment / Admission

Both use class-table inheritance, where the subtype's primary key is also a foreign key back to the supertype. Composite foreign keys on `(ID, EmployeeType)` and `(ID, EncounterType)`, combined with CHECK constraints on the discriminator columns, mean the database itself enforces that a Doctor row can't drift out of sync with its Employee row (and same for Encounter/Appointment/Admission). This isn't just handled by application logic — it's a hard constraint.

## Data integrity

- CHECK constraints on business rules — Aadhaar ID format, positive amounts, non-negative fees, valid quantities
- Indexes on frequently joined and filtered columns to keep multi-table queries performant
- Generated columns for derived values (e.g. line totals on bill items) so totals can't drift out of sync with quantity/price

## Views, procedures, and reporting

Beyond the base schema, the project includes:
- **Views** for common operational lookups (available rooms, outstanding bills, doctor workload)
- **Stored procedures** for repeatable operations like admitting a patient, discharging a patient, or generating a bill from an encounter's charges
- **Aggregation queries** for reporting — revenue by department, bed occupancy by room type, top-ordered lab tests, average consultation load per doctor


Requires MySQL 8.0+ (uses CHECK constraints and generated columns).
