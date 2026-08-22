Sumit Hotel - Relational Database Project
A relational database modeling hotel operations  guest reservations, room inventory, staff, add-on services, and payments - built as a group project covering DDL, DML, and DQL, each staged and committed as its own phase.
Domain
Hotel booking. The schema tracks guests, the rooms they reserve, the staff who process bookings, optional services guests order during a stay (spa, breakfast, airport transfer, etc.), and the payments collected against each reservation.
Team — Group 3 DBMS
Collins - @collinskyalo-dev (repo owner) 
Giftson - @Giftson-dev
Nerissa - @nerissagacheri
Michael Mwaniki — @michaelmwaniki97-lgtm, 
Peter kanuthu - @0380kanuthu-web
Khalid - @Boiicykhalid
Tabitha -@tabitha25onyango-2026
Wangira - @wonderwangira-byte
Individual contributions are visible in the repo's commit history and branches.
Repository Structure
dbms-project/
├── README.md
├── ddl/                        # CREATE TABLE only — one file per table
│   ├── 01_guests.sql
│   ├── 02_rooms.sql
│   ├── 03_staff.sql
│   ├── 04_services.sql
│   ├── 05_reservations.sql
│   ├── 06_reservation_rooms.sql
│   ├── 07_reservation_services.sql
│   └── 08_payments.sql
├── dml/                        # INSERT only — one file per table, same order
│   ├── 01_guests.sql
│   ├── 02_rooms.sql
│   ├── 03_staff.sql
│   ├── 04_services.sql
│   ├── 05_reservations.sql
│   ├── 06_reservation_rooms.sql
│   ├── 07_reservation_services.sql
│   └── 08_payments.sql
├── dql/                        # SELECT / VIEW only — grouped by domain
│   ├── 01_guest_queries.sql
│   ├── 02_room_queries.sql
│   ├── 03_staff_queries.sql
│   ├── 04_reservation_queries.sql
│   ├── 05_service_queries.sql
│   ├── 06_payment_queries.sql
│   └── 07_views.sql
└── docs/
    └── erd.png                 # entity-relationship diagram
Files are numbered in foreign-key dependency order. ddl/ and dml/ must be run in that numeric order — 05_reservations.sql references guests and staff, so those have to exist first. Within a folder, one person can own one numbered file/table pair independently; applying them to a live database still has to follow the numbering, since that's what the foreign keys require, not an arbitrary convention.
Entity-Relationship Overview
8 tables, including two many-to-many relationships via junction tables:
guests — people who book stays
rooms — physical room inventory (type, nightly rate, status)
staff — hotel employees (position, hire date, salary)
services — add-ons guests can order (spa, breakfast, transfers, etc.)
reservations — one booking by one guest, optionally taken by a staff member
reservation_rooms (junction) — a reservation can span multiple rooms
reservation_services (junction) — a reservation can include multiple services
payments — money collected against a reservation
See docs/erd.png for the full diagram.
How to Run
Against a fresh MySQL 8.0+ database, in this exact order:
# 1. Schema
for f in ddl/*.sql; do mysql -u <user> -p <database> < "$f"; done

# 2. Seed data
for f in dml/*.sql; do mysql -u <user> -p <database> < "$f"; done

# 3. Queries and views (optional — for verification)
for f in dql/*.sql; do mysql -u <user> -p <database> < "$f"; done
Each script has been tested to run cleanly, top to bottom, with zero errors, in this order.
Sample Queries & Views
dql/ contains 15 queries covering COUNT, SUM, AVG, MIN/MAX, GROUP BY, ORDER BY (including multi-column sorts), HAVING, a scalar subquery, and a correlated EXISTS/NOT EXISTS query. Each query is preceded by a comment stating the real-world question it answers.
Two views live in dql/07_views.sql:
guest_lifetime_value — total reservations and lifetime spend per guest, for identifying high-value or loyal guests.
room_revenue_summary — bookings and revenue generated per room, for spotting underused inventory.
Each view is followed by an example query demonstrating its use.
Commit Convention
ddl: <what you added/changed>
dml: <what data you added>
dql: <what question the query answers>
