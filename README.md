# Clinic Booking System - Database Schema

This repository contains the SQL script to create a relational database schema for a Clinic Booking System using MySQL.

## Overview

The Clinic Booking System database manages appointments between patients and doctors at a clinic. It includes information about:

- Patients
- Doctors and their specialties
- Appointment bookings
- Clinic rooms

The database enforces relationships and constraints to ensure data integrity and prevent scheduling conflicts.

## Database Schema

### Tables

- **Specialty**: Stores medical specialties (e.g., Cardiology, Dermatology).
- **Patient**: Contains patient personal details.
- **Doctor**: Contains doctor details and links to their specialty.
- **Room**: Represents clinic rooms where appointments take place.
- **Appointment**: Records patient bookings with doctors in specific rooms at particular times.

### Key Features

- Primary and foreign key constraints for referential integrity.
- Unique constraints on emails, room numbers, and specialty names.
- Appointment scheduling restrictions to prevent double-booking of doctors and rooms.
- Status tracking of appointments (`scheduled`, `completed`, `cancelled`).

## Getting Started

### Prerequisites

- MySQL Server installed and running.
- MySQL client or GUI tool (e.g., MySQL Workbench, phpMyAdmin) or VS Code with SQL extensions.

### Installation

1. Clone this repository or download the `clinic_booking_system.sql` file.

2. Execute the SQL script to create the database and tables:

```bash
mysql -u your_username -p < path/to/clinic_booking_system.sql
