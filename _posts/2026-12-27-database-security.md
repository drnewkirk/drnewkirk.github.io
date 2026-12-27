---
title: Centralizing Data and Application Security
categories: [Projects, Database Engineering]
tags: [mongodb, nodejs, express, jwt, bcrypt, security, docker]
description: Improving database architecture, data integrity, authentication, and authorization within a centralized inventory management system.
mermaid: true
---

## Overview

The original Warehouse Inventory Management System relied on SQLite
to store inventory records and user credentials locally on an
Android device.

As the application evolved into a client-server architecture,
centralized data storage became necessary to support shared access
to inventory information and provide greater control over data
integrity and security.

## Database Architecture

MongoDB was introduced as the centralized database, with a Node.js
and Express REST API responsible for managing access to application
data.

```mermaid
flowchart TD
    A[Android Application] <--> B[Express REST API]
    B <--> C[(Inventory Collection)]
    B <--> D[(Users Collection)]
    B <--> E[(Counters Collection)]
```

This architecture separates the client application from direct
database access and establishes a controlled interface for
interacting with stored information.

## Database Collections

| Collection | Purpose                                   |
| ---------- | ----------------------------------------- |
| Inventory  | Stores inventory records and quantities   |
| Users      | Stores user accounts and hashed passwords |
| Counters   | Manages sequential inventory identifiers  |

Separating these responsibilities provides a more organized database
structure and supports independent management of different types
of application data.

## Data Integrity

Several database-level safeguards were implemented to improve
the consistency and reliability of inventory information.

### Unique Indexes

A unique index was introduced on the inventory identifier field
to prevent duplicate inventory records from being created.

This allows the database itself to enforce identifier uniqueness
rather than relying exclusively on validation within the application.

### Schema Validation

MongoDB schema validation was implemented to enforce requirements
for stored inventory documents.

Validation includes:

- Required inventory fields
- Appropriate data types
- Nonnegative integer quantities
- Handling of optional description fields

These safeguards help prevent invalid information from entering
the database regardless of where a request originates.

### Sequential Identifier Generation

A dedicated counters collection supports centralized sequential
inventory identifier generation.

This preserves the existing inventory numbering convention while
moving responsibility for identifier generation to the backend.

## Authentication

User authentication was migrated from the Android application's
local database to the centralized backend.

Passwords are hashed using bcrypt before being stored in MongoDB.
This prevents user passwords from being stored as readable plaintext.

JSON Web Tokens are used to authenticate subsequent requests
made to protected API endpoints.

```mermaid
sequenceDiagram
    participant Client as Android Application
    participant API as Authentication API
    participant DB as MongoDB

    Client->>API: Submit credentials
    API->>DB: Retrieve user account
    DB-->>API: Return stored password hash
    API->>API: Verify password
    API-->>Client: Return JWT if valid
    Client->>API: Authenticated API request
    API->>API: Validate token and permissions
    API-->>Client: Authorized response
```

The Android application manages authenticated sessions and handles
logout, session restoration, and expired or invalid authentication
tokens.

## Authorization

Administrative permissions are enforced at the API level rather
than relying on restrictions within the Android interface.

For example, inventory deletion is restricted to users with
administrative privileges.

Server-side authorization provides an additional layer of protection
by preventing unauthorized operations even when requests originate
outside the intended client application.

## Containerization and Persistence

Docker Compose provides a consistent environment for running
the backend services and MongoDB.

Persistent storage allows database information to survive
container restarts, reducing the risk of losing application data
during routine development and service management.

## Testing and Validation

Database integrity and authentication behavior were evaluated
through testing of several scenarios.

| Test Scenario                  | Expected Behavior            |
| ------------------------------ | ---------------------------- |
| Duplicate inventory identifier | Reject conflicting record    |
| Negative inventory quantity    | Reject invalid quantity      |
| Invalid authentication token   | Reject protected request     |
| Expired authentication token   | Require valid authentication |
| Unauthorized deletion request  | Deny operation               |

These protections reinforce the importance of validating information
and enforcing permissions across multiple layers of an application.

## Future Considerations

Further improvements include expanding centralized activity logging,
implementing additional security testing, strengthening deployment
configuration, and reviewing how authentication secrets and sensitive
information are managed in a production environment.

## Conclusion

The migration to MongoDB involved more than replacing an existing
database technology. It required reconsidering how application data
is stored, accessed, validated, and protected.

Introducing centralized authentication, database constraints,
and server-side authorization established a more maintainable
foundation for the inventory management system.

## Source Code

[View the project on GitHub](https://github.com/drnewkirk/CS499-Computer-Science-Capstone-Project)
