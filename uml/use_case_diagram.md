# Use Case Diagram

```mermaid
usecaseDiagram
    actor Admin as "Admin User"

    package "Hospital Management System" {
        usecase "View Doctors List" as UC1
        usecase "View Doctor Schedule" as UC2
        usecase "View Appointments List" as UC3
        usecase "Create Appointment" as UC4
        usecase "Search Patients" as UC5
        usecase "Check Availability" as UC6
    }

    Admin --> UC1
    Admin --> UC2
    Admin --> UC3
    Admin --> UC4
    Admin --> UC5

    UC4 ..> UC6 : <<include>>
    UC4 ..> UC5 : <<include>>
```
