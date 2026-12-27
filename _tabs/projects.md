---
title: Projects
layout: page
icon: fas fa-code
order: 2
---

A collection of software development projects demonstrating my experience
with application development, backend services, database architecture,
systems integration, and performance optimization.

## Warehouse Inventory Management System

A centralized inventory management system designed to provide warehouse
employees with access to inventory records, quantity adjustments, and
stock management functionality.

Originally developed as a standalone Android application, the project
evolved into a client-server architecture supported by a REST API and
a centralized MongoDB database.

### Technologies

- Java and Android
- Node.js and Express
- MongoDB and SQLite
- Retrofit and Gson
- Docker Compose
- JUnit
- JWT and bcrypt

### Key Features

- Inventory creation, retrieval, modification, and deletion
- Centralized inventory storage through a REST API
- Optimized inventory search functionality
- User authentication and role-based authorization
- Database indexing and schema validation
- Low-stock notifications
- Automated testing and performance benchmarking

### Technical Highlights

The application was redesigned to separate the mobile interface from
backend data management, improving maintainability and providing a
foundation for multiple clients to access centralized inventory data.

Search performance was evaluated using datasets containing up to
50,000 records. The preprocessed search implementation demonstrated
speed improvements of up to approximately 11 times over the baseline
in project benchmarks.

### Source Code

- [Warehouse Inventory Management System](https://github.com/drnewkirk/CS499-Computer-Science-Capstone-Project)
- [Original Android Application](https://github.com/drnewkirk/CS360-Warehouse-Inventory-App)

---

## Travlr Getaways

Travlr Getaways is a full-stack web application designed around a travel
and reservation management platform.

The project combines a customer-facing website, an administrative
interface, backend services, and a centralized database.

### Technologies

- JavaScript and TypeScript
- Angular
- Node.js and Express
- MongoDB
- REST APIs
- Handlebars
- HTML and CSS

### Key Features

- Dynamic travel listings
- Administrative single-page application
- RESTful backend services
- Centralized database management
- User authentication
- Separation of frontend and backend responsibilities

### Technical Highlights

This project provided practical experience developing and integrating
the individual components of a full-stack application. The architectural
concepts explored throughout its development also influenced the design
of my Warehouse Inventory Management System.

### Source Code

- [Travlr Getaways Repository](https://github.com/drnewkirk/CS465-FullStackDevelopment)

### Technical Case Studies

- [Modernizing Warehouse Inventory Architecture]({% post_url 2026-12-27-inventory-architecture %})
- [Optimizing Inventory Search Performance]({% post_url 2026-12-27-inventory-search %})
- [Centralizing Data and Application Security]({% post_url 2026-12-27-database-security %})
