
# Global Airport Analytics | Airport Communication Infrastructure Analysis

## Project Overview

The **Global Airport Analytics – Airport Communication Infrastructure Analysis** project focuses on analyzing global airport distribution and airport communication infrastructure using publicly available aviation datasets.

The project explores airport distribution across countries and continents, airport operational characteristics, communication frequency records, communication types, frequency bands, and infrastructure coverage.

The objective is to transform raw aviation datasets into meaningful analytical insights that can support airport infrastructure planning, geographical analysis, and communication infrastructure assessment.

This project follows an end-to-end data analytics workflow involving data collection, data cleaning, data validation, feature engineering, SQL analysis, exploratory data analysis, data modeling, and interactive visualization using Power BI.

---

## Business Problem

Airport infrastructure planning requires an understanding of the geographical distribution of airports, their operational characteristics, and the communication infrastructure information available across different regions.

However, aviation datasets are distributed across multiple data sources and contain different attributes, missing values, inconsistent data, and varying levels of information.

The objective of this project is to analyze global airport data and airport communication frequency records to understand:

- How airports are distributed across countries and geographical regions.
- What types of airports exist across the global aviation network.
- How airport operational characteristics vary geographically.
- What communication frequency records are available across airports.
- Which communication types and frequency bands are represented.
- How communication infrastructure records are distributed across countries.
- How airport-level and country-level infrastructure coverage can be analyzed.

---

## Project Objectives

- Analyze the global distribution of airports.
- Explore airport distribution across countries and continents.
- Analyze airport types and scheduled-service availability.
- Examine airport identification code availability.
- Analyze airport geographical coordinates and elevation.
- Identify and validate data quality issues.
- Analyze airport communication frequency records.
- Categorize communication frequencies into frequency bands.
- Analyze communication types and frequency-record counts.
- Develop country-level communication infrastructure coverage metrics.
- Build an interactive Power BI dashboard for global airport and communication infrastructure analysis.

---

## Dataset Source

The datasets used in this project were obtained from **OurAirports**, a publicly available aviation data source.

Dataset Source: https://ourairports.com/data/

The project uses three datasets:

| Dataset | Description |
|---|---|
| Airports | Contains airport information including geographical location, airport type, identification codes, elevation, and operational characteristics. |
| Airport Frequencies | Contains airport communication frequency records and associated communication information. |
| Countries | Contains country-related information and country identification codes. |

### Datasets Used

#### 1. Airports Dataset

Contains information about airports around the world.

Key attributes include:

- Airport ID
- Airport Name
- Airport Type
- Latitude
- Longitude
- Elevation
- Country Code
- Region Code
- Municipality
- IATA Code
- ICAO Code
- GPS Code
- Scheduled Service

#### 2. Airport Frequencies Dataset

Contains communication frequency information associated with airports.

Key attributes include:

- Frequency ID
- Airport Reference ID
- Frequency Type
- Description
- Frequency in MHz

#### 3. Countries Dataset

Contains country-related information used to support geographical analysis.

Key attributes include:

- Country Code
- Country Name
- Continent
- ISO Country Information

---

## Tools and Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning, analysis, validation, and feature engineering |
| Pandas | Data manipulation and preprocessing |
| NumPy | Numerical operations and analytical processing |
| Jupyter Notebook | Exploratory data analysis and data processing workflow |
| SQL | Data validation, querying, transformations, and analytical checks |
| Power BI | Interactive dashboard development and visualization |
| Power Query | Data preparation and transformation within Power BI |
| DAX | Measures, calculations, and analytical metrics |
| Git | Version control |
| GitHub | Project documentation and source code management |

---

# Project Workflow

The project follows an end-to-end data analytics workflow.

1. Data Collection
2. Data Organization
3. SQL-Based Data Validation and Preparation
4. Python Data Cleaning
5. Exploratory Data Analysis
6. Feature Engineering
7. Infrastructure Coverage Analysis
8. Data Modeling in Power BI
9. Dashboard Development
10. Business Insights and Interpretation

---

## 1. Data Collection

The datasets were collected from the publicly available OurAirports data repository.

Three datasets were downloaded:

- `airports.csv`
- `airport-frequencies.csv`
- `countries.csv`

These datasets were used as the raw data sources for the project.

The raw datasets were preserved separately to maintain the original source data and allow the analysis to be reproduced.

---

## 2. Data Organization

The datasets were organized into separate folders based on their processing stage.

### Raw Data

The raw datasets were stored without modifying the original source files.

### Cleaned Data

Cleaned datasets were organized separately after data preparation and validation.

This separation helps maintain a structured analytics workflow and makes it easier to track the transformation process.

---

## 3. SQL-Based Data Validation and Preparation

SQL was used to inspect and validate the datasets and perform data preparation activities.

Separate SQL scripts were created for the three datasets.

### SQL Analysis Performed

- Data inspection and validation.
- Identification of missing values.
- Duplicate record checks.
- Data consistency checks.
- Column selection and data preparation.
- Validation of airport reference relationships.
- Inspection of country and airport identifiers.
- Preparation of cleaned tables for further analysis.

### SQL Scripts

| SQL Script | Purpose |
|---|---|
| `countries.sql` | Country dataset inspection and preparation |
| `airports.sql` | Airport dataset inspection and preparation |
| `airport_frequencies.sql` | Airport communication frequency analysis and validation |

The SQL scripts are stored inside the `data/sql/` directory.

---

## 4. Python Data Cleaning and Analysis

Python was used for data cleaning, exploratory data analysis, data validation, feature engineering, and analytical processing.

The analysis was performed using Jupyter Notebook.

### Libraries Used

```python
import pandas as pd
import numpy as np
```

### Data Loading

The cleaned datasets were loaded into Pandas DataFrames for further analysis.

### Data Type Conversion

Data types were reviewed and converted where required.

Examples include:

- Latitude
- Longitude
- Elevation
- Frequency values in MHz

Appropriate data types were used to support numerical analysis and visualization.

### Data Validation

The datasets were examined for:

- Missing values.
- Invalid geographical coordinates.
- Inconsistent country codes.
- Invalid frequency values.
- Airport identification code availability.
- Data consistency issues.

### Country Code Validation

Country code consistency was examined during the analysis.

A country code correction involving Namibia was addressed, followed by country code validation.

### Geographical Analysis

Geographical attributes were analyzed to understand airport distribution across countries, continents, and regions.

### Airport Analysis

The airport dataset was explored to analyze:

- Airport types.
- Scheduled service availability.
- IATA code availability.
- ICAO code availability.
- GPS code availability.
- Airport elevation.
- Geographical coordinates.

### Outlier and Data Quality Analysis

Airport geographical and elevation values were examined to identify potentially unusual values.

Outlier analysis was used as an analytical validation step rather than automatically removing every unusual observation.

---

## 5. Feature Engineering

Feature engineering was performed to create additional analytical attributes that could support airport and communication infrastructure analysis.

### 1. Geographical Region

Geographical region information was mapped or derived to support regional airport analysis.

### 2. Airport Size Categorization

Airport characteristics were used to create airport size-related categories for analytical segmentation.

### 3. Scheduled Service Feature

Scheduled-service information was prepared to support airport operational analysis.

### 4. Airport Identification Code Availability

Additional analytical attributes were created to examine the availability of airport identification codes, including:

- IATA Code Availability
- ICAO Code Availability
- GPS Code Availability

### 5. Frequency Band Categorization

Communication frequency values in MHz were categorized into frequency bands to support frequency distribution analysis.

### 6. Recorded Frequency Count

The number of communication frequency records associated with each airport was aggregated.

This feature supports the analysis of the number of recorded communication frequency entries associated with individual airports.

### 7. Distinct Communication Types

The distinct communication types associated with airports were analyzed to understand the variety of communication records available.

### 8. Infrastructure Coverage Category

Infrastructure coverage categories were developed to support country-level communication infrastructure analysis.

These categories were used as analytical classifications within the project.

---

## 6. Airport Communication Infrastructure Analysis

The airport frequency dataset was analyzed to explore communication infrastructure information recorded for airports.

### Analysis Performed

- Communication frequency distribution.
- Communication type analysis.
- Frequency band categorization.
- Frequency values in MHz.
- Airport-level frequency record aggregation.
- Distinct communication type aggregation.
- Frequency description availability.
- Frequency data validation.
- Airport reference validation.
- Country-level communication infrastructure analysis.

The analysis focuses on the communication frequency records available in the dataset.

---

## 7. Country-Level Infrastructure Coverage Analysis

Country-level analysis was performed to explore the distribution of airports and communication infrastructure records across countries.

The analysis includes:

- Airport counts by country.
- Communication infrastructure record aggregation.
- Country-level infrastructure coverage metrics.
- Coverage percentage calculations.
- Infrastructure coverage categorization.
- Country-level analytical summaries.

These metrics are intended to support comparative analysis of the available airport communication data across countries.

---

## 8. Power BI Data Modeling

Power BI was used to create the data model and interactive dashboards.

Three main datasets were integrated into the analytical model:

- `countries_final`
- `airports_final`
- `airport_frequencies_final`

### Data Model Relationships

The model follows a relational structure.

#### Countries to Airports

| Attribute | Value |
|---|---|
| Primary/Lookup Table | Countries |
| Related Table | Airports |
| Relationship | One-to-Many |
| Join Columns | `countries_final[code]` to `airports_final[iso_country]` |

One country can contain multiple airports, while the country code in the country lookup table represents the country.

#### Airports to Airport Frequencies

| Attribute | Value |
|---|---|
| Primary/Lookup Table | Airports |
| Related Table | Airport Frequencies |
| Relationship | One-to-Many |
| Join Columns | `airports_final[id]` to `airport_frequencies_final[airport_ref]` |

One airport can have multiple communication frequency records.

### Relationship Design

One-to-many relationships were used because:

- A country can contain multiple airports.
- An airport can contain multiple frequency records.
- Lookup-side keys are expected to be unique.
- Foreign-key values can repeat across multiple records.

The relationships allow geographical and airport-level filters to propagate through the model and support interactive analysis.

---

## 9. Power BI Dashboards

The project includes interactive dashboards developed using Power BI.

### Dashboard 1: Global Airport Distribution

This dashboard focuses on the geographical and operational distribution of airports worldwide.

Analytical areas include:

- Global airport distribution.
- Airport distribution across countries.
- Airport distribution across continents.
- Airport type analysis.
- Scheduled-service analysis.
- Geographical distribution.
- Airport operational characteristics.

### Dashboard 2: Airport Communication Infrastructure Analysis

This dashboard focuses on the available communication frequency records and infrastructure-related analytical metrics.

Analytical areas include:

- Communication frequency distribution.
- Communication type analysis.
- Frequency band distribution.
- Frequency analysis in MHz.
- Airport communication frequency records.
- Infrastructure coverage analysis.
- Country-level infrastructure distribution.

### Dashboard Navigation

A home/navigation page was designed to provide a structured entry point to the dashboards.

Navigation buttons were implemented using Power BI button actions to allow users to move between dashboard pages.

---

## 10. Business Applications

The analysis can support exploratory assessment and planning activities related to airport infrastructure.

Potential applications include:

- Global airport distribution analysis.
- Geographical infrastructure assessment.
- Airport classification and segmentation.
- Communication frequency record analysis.
- Country-level infrastructure comparisons.
- Airport communication data availability assessment.
- Exploratory infrastructure planning.

The project is an analytical exercise based on publicly available data and does not represent an official assessment of airport communication infrastructure or regulatory compliance.

---

## Repository Structure

```text
Global-Airport-Analytics/
│
├── README.md
│
├── data/
│   ├── raw/
│   │   ├── airports.csv
│   │   ├── airport-frequencies.csv
│   │   └── countries.csv
│   │
│   ├── cleaned/
│   │   ├── airports_clean.csv
│   │   ├── airport_frequencies_clean.csv
│   │   └── countries_clean.csv
│   │
│   └── sql/
│       ├── airports.sql
│       ├── airport_frequencies.sql
│       └── countries.sql
│
├── python/
│   └── airport_communication_infrastructure_analysis.ipynb
│
├── powerbi/
│   └── Airport Communication Analysis.pbix
│
├── presentation/
│   └── Airport_Communication_Analysis_Updated.pptx.pdf
│
└── .gitignore
```

---

## How to Reproduce the Project

### Step 1: Clone the Repository

```bash
git clone https://github.com/shivampa859/Global-Airport-Analytics.git
```

### Step 2: Navigate to the Project Directory

```bash
cd Global-Airport-Analytics
```

### Step 3: Install Python Dependencies

Install the required Python libraries:

```bash
pip install pandas numpy jupyter notebook
```

### Step 4: Download the Source Datasets

Visit:

https://ourairports.com/data/

Download the required datasets:

- Airports
- Airport Frequencies
- Countries

Place the raw datasets inside the `data/raw/` directory using the filenames and folder structure documented in this repository.

### Step 5: Prepare the Datasets

Use the SQL scripts provided in:

```text
data/sql/
```

Execute the scripts in the appropriate order:

1. `countries.sql`
2. `airports.sql`
3. `airport_frequencies.sql`

Ensure that the required tables are available before executing dependent queries.

### Step 6: Run the Python Notebook

Open the Jupyter Notebook:

```text
python/airport_communication_infrastructure_analysis.ipynb
```

Run the notebook cells sequentially to perform the data processing, validation, feature engineering, and analysis.

Ensure that the notebook's dataset paths match the repository directory structure.

### Step 7: Open the Power BI Report

Open:

```text
powerbi/Airport Communication Analysis.pbix
```

If necessary, update the dataset paths in Power BI to point to the local files.

---

## Limitations

- The analysis is based on publicly available datasets.
- The project does not use real-time airport operational data.
- Communication frequency records may not represent the complete infrastructure of every airport.
- The availability of recorded frequency information should not be interpreted as confirmation of operational availability or regulatory compliance.
- Country-level coverage metrics are based on the definitions and calculations implemented within the project.
- Data quality and completeness may vary across countries and airports.
- The project is intended for analytical and educational purposes.

---

## Author

**Shivam Patel**

Data Analytics | Python | SQL | Power BI

GitHub: https://github.com/shivampa859

---

## Feedback

If you have suggestions, feedback, or ideas for improving this project, feel free to explore the repository and share your thoughts.
