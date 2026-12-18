# 🚗 KARI — Car Rental Database

> A relational database designed to manage the daily operations of a small car rental agency in Nador, Morocco.

## 📌 Project Overview

**KARI** is a database design and SQL project developed as part of the YouCode training program.

The project focuses on designing and implementing a relational database for a car rental agency that needs to manage its customers, vehicles, reservations, payments, and vehicle maintenance records.

The goal is to replace manual record-keeping with a structured database that ensures data consistency, reduces duplication, and makes information easier to retrieve and manage.

## 🎯 Project Objectives

- Design a relational database adapted to a car rental business.
- Identify entities, attributes, primary keys, and foreign keys.
- Define relationships and constraints between tables.
- Create and populate the database using SQL scripts.
- Write SQL queries to retrieve and analyze business information.
- Ensure data integrity and consistency.

## 🛠️ Technologies

| Technology | Purpose |
|---|---|
| MySQL | Relational database management system |
| SQL | Database creation, data manipulation, and querying |
| dbdiagram.io | Entity Relationship Diagram (ERD) |

## 🗂️ Database Structure

**Database name:** `kari`

The database contains five main tables:

| Table | Description |
|---|---|
| `clients` | Stores customer information. |
| `voitures` | Stores information about rental vehicles. |
| `reservations` | Manages vehicle rental reservations. |
| `paiements` | Records payments associated with reservations. |
| `entretiens` | Tracks vehicle maintenance and servicing. |

## 🔗 Entity Relationships

The database uses the following relationships:

| Relationship | Cardinality | Description |
|---|---|---|
| Clients → Reservations | 1:N | A client can make multiple reservations. |
| Voitures → Reservations | 1:N | A vehicle can be associated with multiple reservations over time. |
| Reservations → Paiements | 1:N | A reservation can have multiple payment records. |
| Voitures → Entretiens | 1:N | A vehicle can have multiple maintenance records. |

### Entity Relationship Diagram

The ERD represents the database entities, their attributes, and the relationships between them.

![KARI Entity Relationship Diagram](docs/ERD.png)

## 📁 Project Structure

```text
Kari/
│
├── database/
│   ├── schema.sql
│   ├── seed.sql
│   └── queries.sql
│
├── docs/
│   └── ERD.png
│
└── README.md
```

## ⚙️ Installation & Setup

### Prerequisites

- MySQL Server
- MySQL Command Line Client or MySQL Workbench
- Git

### 1. Clone the repository

```bash
git clone https://github.com/HolyAtomic/Kari-sql.git
```

```bash
cd Kari
```

### 2. Create the database and tables

Execute the schema script:

```sql
SOURCE database/schema.sql;
```

This script creates the database structure, including tables, primary keys, foreign keys, and constraints.

### 3. Insert initial data

Execute the seed script:

```sql
SOURCE database/seed.sql;
```

This script inserts the initial records into the database.

### 4. Execute SQL queries

Execute the queries script:

```sql
SOURCE database/queries.sql;
```

This script contains SQL queries used to retrieve and analyze information from the database.

## 📊 SQL Queries

The `queries.sql` file demonstrates different SQL operations, including:

- Retrieving records from individual tables.
- Selecting specific columns.
- Filtering records using conditions.
- Sorting results.
- Combining related information.
- Joining multiple tables.
- Performing calculations and aggregations.
- Analyzing rental and payment information.

## 🧩 Database Design Principles

The database was designed around the following principles:

**1. Data Integrity**

Primary keys and foreign keys establish relationships and maintain referential integrity between tables.

**2. Data Consistency**

Constraints help prevent invalid or inconsistent records.

**3. Reduced Data Redundancy**

Information is separated into dedicated tables to avoid unnecessary duplication.

**4. Relational Structure**

The database uses relationships to connect customers, vehicles, reservations, payments, and maintenance records.

## 🧪 Testing

The database can be tested by executing the SQL scripts in the following order:

1. `schema.sql` — Create the database structure.
2. `seed.sql` — Insert initial records.
3. `queries.sql` — Execute and verify the SQL queries.

Each script should execute successfully without unexpected SQL errors.

## 👨‍💻 Author

**Oussama Jrhaider**

- GitHub: [@HolyAtomic](https://github.com/HolyAtomic)
- LinkedIn: [Oussama Jrhaider](https://www.linkedin.com/in/oussama-jrhaider-a0b106281)

## 📄 License

This project was developed for educational purposes as part of the YouCode training program.