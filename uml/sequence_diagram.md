# Sequence Diagram: Create Appointment

```mermaid
sequenceDiagram
    participant Admin as Frontend (Admin)
    participant API as API Controller
    participant Model as Appointment Model
    participant DB as Database

    Admin->>API: POST /api/v1/appointments (params)
    activate API
    
    API->>Model: new(params)
    activate Model
    
    Model->>Model: validate()
    Model->>DB: Check Overlap (SQL)
    activate DB
    DB-->>Model: Result
    deactivate DB
    
    alt Valid
        Model->>DB: save()
        activate DB
        DB-->>Model: true
        deactivate DB
        Model-->>API: true
        API-->>Admin: 201 Created (JSON)
    else Invalid
        Model-->>API: false (errors)
        API-->>Admin: 422 Unprocessable Entity (JSON)
    end
    
    deactivate Model
    deactivate API
```
