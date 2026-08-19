# Banking App

A Java console application for managing a bank's branches, accounts, customers, and transactions, backed by a SQLite database accessed through JDBC.

## Overview

This project simulates core banking operations through a simple menu-driven console interface: creating customers, viewing accounts, making deposits/withdrawals, transferring funds between accounts, generating account summaries, and flagging accounts below a minimum balance threshold.

## Schema Design

The database has 6 tables, related as shown in the ER diagram in `docs/BankApp_Writeup.pdf`:

- **Branches** — holds each bank branch's info
- **Accounts** — holds info about the bank's accounts
- **Customers** — holds info about each customer
- **Transactions** — stores a record of transactions that occur
- **AccountHolders** — connects customers to the accounts they hold
- **AccountReviews** — stores reviews that can be written by customers

## Implementation

- Built with Java, using JDBC for the database connection
- Developed in IntelliJ IDEA
- Uses the [sqlite-jdbc](https://github.com/xerial/sqlite-jdbc/releases) driver

## Project Structure

```
BankApp/
├── src/
│   └── BankApp.java          # Main application (JDBC connection, menu, CRUD operations)
├── sql/
│   └── BankingApp.sql        # Schema, constraints, sample data, and query exercises
├── docs/
│   └── BankApp_Writeup.pdf   # Design write-up, ER diagram, and screenshots
└── README.md
```

## Features

- Add new customers
- View all accounts
- Deposit / withdraw funds
- Transfer funds between accounts
- Generate an account summary (balance, total deposits, total withdrawals, transaction count)
- Low balance alerts based on a configurable threshold

## Getting Started

1. Download the [sqlite-jdbc](https://github.com/xerial/sqlite-jdbc/releases) driver.
2. In IntelliJ, add the driver `.jar` to the project structure under Modules/Libraries.
3. Run `src/BankApp.java`.
4. Use the on-screen menu to interact with the application.

## SQL

`sql/BankingApp.sql` contains the full schema definition, constraints, sample data inserts, indexing, views, and a set of query and transaction exercises (including multi-statement transactions with `BEGIN`/`COMMIT`/`ROLLBACK`) used to test and demonstrate the schema.

## Author

Zach Gray
