SecurePay Analytics: A Privacy-First Fintech Data Platform
This project documents the implementation of a modern data pipeline using dbt and Snowflake, with a rigorous focus on Data Privacy Engineering.

Data Privacy Engineering
This project applies data protection techniques to comply with international privacy standards from the ingestion phase:

PII Pseudonymization: Implementation of SHA-256 hashing algorithms to protect personally identifiable information (PII), specifically the customer_id field.

Data Masking: Transformation of sensitive data in the staging layer to ensure that identifiable information is inaccessible in the final analytical layers.

Privacy Documentation: Use of metadata through schema.yml files in dbt for auditing and control of sensitive columns.

Integrity Testing: Implementation of automated tests (unique, not_null) to validate the consistency of the generated privacy tokens.

Tech Stack
Data Warehouse: Snowflake

Transformation Tool: dbt (Data Build Tool)

Language: SQL

Security: SHA-256 Hashing for PII protection

Modeling Architecture
Staging Layer: Initial data processing and application of privacy logic (ID Hashing).

Marts Layer: Business models optimized for analytical consumption, based exclusively on anonymized data.

Execution Instructions
Clone the repository: git clone https://github.com/fmwihler/SecurePay-Analytics-A-Privacy-First-Fintech-Data-Platform.git

Environment Configuration: Configure the profiles.yml file with the corresponding credentials for the Snowflake connection.

Run Models: dbt run

Integrity and Security Validation: dbt test
