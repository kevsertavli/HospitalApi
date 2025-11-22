# Class Diagram

```mermaid
classDiagram
    class Doctor {
        +Integer id
        +String name
        +String speciality
        +datetime created_at
        +datetime updated_at
        +schedule(date)
    }

    class Patient {
        +Integer id
        +String name
        +String phone
        +String email
        +Date birthdate
        +datetime created_at
        +datetime updated_at
    }

    class Appointment {
        +Integer id
        +Integer doctor_id
        +Integer patient_id
        +datetime start_time
        +datetime end_time
        +String reason
        +String status
        +datetime created_at
        +datetime updated_at
        +validate_no_overlap()
    }

    Doctor "1" -- "*" Appointment : has_many
    Patient "1" -- "*" Appointment : has_many
    Doctor "*" -- "*" Patient : has_many (through appointments)
```
