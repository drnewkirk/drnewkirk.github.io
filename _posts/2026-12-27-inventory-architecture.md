---
title: Modernizing Warehouse Inventory Architecture
categories: [Projects, Software Engineering]
tags: [android, java, nodejs, mongodb, rest-api, docker]
description: Migrating a standalone Android inventory application to a centralized client-server architecture.
---

## Overview

The Warehouse Inventory Management System began as a standalone Android
application built using Java and SQLite. Although the original application
provided the necessary inventory management functionality, its reliance
on local storage limited its ability to operate as a centralized system.

To address this limitation, I redesigned the application's architecture
to incorporate dedicated backend services and centralized data storage.

## Architecture

The updated architecture separates the application into three layers:

| Layer    | Technology          | Responsibility                      |
| -------- | ------------------- | ----------------------------------- |
| Frontend | Android and Java    | User interface and interaction      |
| Backend  | Node.js and Express | Application logic and API endpoints |
| Database | MongoDB             | Centralized data storage            |

```mermaid
flowchart TD
    A[Android Application] <-->|HTTP / JSON| B[Express REST API]
    B <--> C[(MongoDB)]
```

This separation allows each component to be maintained independently
and provides a foundation for additional clients to access the same
inventory data.

## Backend Development

The backend was developed using Node.js and Express to provide REST API
endpoints for retrieving, creating, updating, and deleting inventory
records.

The backend is organized into separate components responsible for
routing, request processing, and database operations.

| Component              | Purpose                                        |
| ---------------------- | ---------------------------------------------- |
| server.js              | Configures and initializes the backend service |
| routes/inventory.js    | Defines inventory API endpoints                |
| inventoryController.js | Processes and validates incoming requests      |
| inventoryModel.js      | Handles MongoDB inventory operations           |

Separating these responsibilities makes the backend easier to maintain
and expand as additional functionality is introduced.

## Android Integration

The existing Android application was modified to communicate with the
backend using Retrofit and Gson.

Rather than completely rebuilding the application, I retained much of
its existing user interface and data models while replacing local
inventory operations with API requests.

New components were introduced to manage network communication:

| Component                | Purpose                           |
| ------------------------ | --------------------------------- |
| ApiClient.java           | Configures the Retrofit client    |
| InventoryApiService.java | Defines available API operations  |
| InventoryRepository.java | Centralizes inventory data access |

The main inventory screen, item creation process, and item detail
screen were updated to communicate with the centralized backend.

## Containerization

Docker Compose was incorporated to simplify the configuration and
management of the backend environment.

Containerization provides a more consistent development environment
and reduces the amount of manual configuration required to run the
application's supporting services.

## Testing and Results

The primary inventory operations were tested through the Android
application following the migration.

- Inventory retrieval
- Item creation
- Quantity adjustments
- Item deletion

All four operations were successfully completed through the REST API.

The migration established a foundation for centralized inventory
management while preserving the application's existing functionality.

## Design Considerations

Moving from local storage to a network-based architecture introduces
additional considerations, including network availability, asynchronous
communication, error handling, and backend security.

These trade-offs are important when designing systems intended to
operate in environments where availability and reliability matter.

Additional work addressed inventory search performance, database
validation, authentication, and authorization.

## Source Code

[View the project on GitHub](https://github.com/drnewkirk/CS499-Computer-Science-Capstone-Project)
