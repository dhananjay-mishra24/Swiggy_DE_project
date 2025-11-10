# SWIGGY Data Pipeline: End-To-End Data Engineering Project in Snowflake

## Project Overview
This project demonstrates an end-to-end data engineering pipeline for a food delivery platform inspired by Swiggy, built using the Snowflake cloud data platform. It simulates and processes high-volume transactional data to build a scalable and efficient data warehouse system following best practices in data ingestion, transformation, and visualization.

## Motivation
Food aggregators like Swiggy handle millions of food orders daily across multiple cities. Managing data at this scale requires a robust data pipeline for analytics and decision-making. This project walkthrough builds a food-ordering subset data pipeline showcasing key data engineering techniques in Snowflake.

## Architecture
The pipeline follows a three-layer data warehouse architecture in Snowflake:

- **Stage Layer:** Raw CSV data files loaded into Snowflake internal stages.
- **Clean Layer:** Cleansed and type-corrected data with audit columns and staging tables.
- **Consumption Layer:** Star schema dimensional model using fact and dimension tables with SCD2 implementation for tracking changes.

Data flows from source CSVs → staging → transformations → dimensional star schema.

## Data Source and Entities
The simulated data represents the food ordering process with main entities including:

- Location
- Restaurant
- Customer and Customer Address
- Menu
- Delivery Agent
- Order, Order Item, and Delivery transaction tables

An ER diagram models relationships among entities to design the warehouse schema.

## Data Ingestion
- CSV files are segmented into initial load and delta load batches.
- Files are uploaded to Snowflake internal stages using Snowsight's file upload feature.
- COPY commands load data into staging tables with error handling.
- Stream objects capture incremental changes for delta processing.

## Data Transformation and Modeling
- Tables in the clean schema correct data types and add audit metadata.
- Merge operations using Snowflake streams apply SCD2 logic for dimension tables.
- Fact tables capture transactional granularity at the order item level.
- Additional enrichment columns like flags and hashed keys improve analytic capabilities.

## Visualization
A Streamlit dashboard is built on top of Snowflake to present key metrics such as:

- Total revenue
- Average revenue per order and item
- Revenue trends by restaurant and location
- Delivery performance KPIs

## Getting Started

### Prerequisites
- Snowflake account (free trial or paid) with Snowsight access
- Basic knowledge of SQL and Snowflake features
- Python (for running the Streamlit dashboard)

### Instructions
1. Clone this repository.
2. Upload initial and delta CSV data files to Snowflake internal stage.
3. Run the provided SQL scripts sequentially to create database, schemas, and tables.
4. Execute COPY commands to ingest data from stages to staging tables.
5. Run transformation scripts including merges to populate clean and consumption schemas.
6. Launch the Streamlit dashboard to visualize KPIs.

## Tools & Technologies

- **Snowflake** (Cloud Data Warehouse)
- **SQL** (DDL, DML)
- **Dimensional Modeling**
- **CSV Files** (for raw data input)