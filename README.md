# Data Engineering POC with dbt and DuckDB
A proof-of-concept data pipeline implementing the medallion architecture using dbt (data build tool) with DuckDB for analytics transformations.

## Medallion Architecture Implementation
This project follows the medallion architecture pattern with three layers:

**Bronze (Raw) Layer**
- Implemented through dbt seeds
- Raw data in CSV format (`seeds/`)
- Minimal transformations
- Source: `customers.csv`, `orders.csv`, `products.csv`

**Silver (Staging) Layer** 
- Basic data cleaning and standardization
- Implemented in `models/staging/`
- Materialized as views for flexibility
- Models: `stg_customers`, `stg_orders`, `stg_products`

**Gold (Marts) Layer**
- Business-level transformations
- Dimensional modeling (fact/dimension tables)
- Materialized as tables for performance
- Models: `dim_customers`, `fct_sales`

## Project Structure
```
data_engineering_poc/
├── dbt_project/           # dbt project root
│   ├── models/           # SQL transformations
│   │   ├── staging/     # Silver layer
│   │   └── marts/       # Gold layer
│   ├── seeds/           # Bronze layer (source CSVs)
│   └── target/          # Compiled outputs
├── dbt_notebook.ipynb    # Development notebook
└── env_de_test/         # Python environment
```

## Components

### Seeds (Bronze Layer)
Raw CSV files that serve as source data:
- `customers.csv`: Customer demographic data
- `orders.csv`: Transaction records
- `products.csv`: Product catalog

These are loaded into DuckDB using `dbt seed`.

### Models

#### Staging Models (Silver Layer)
First layer of transformations that clean raw data:
- `stg_customers.sql`: Customer data cleaning
- `stg_orders.sql`: Order data cleaning
- `stg_products.sql`: Product data cleaning

#### Marts Models (Gold Layer)
Business-level transformations:
- `dim_customers.sql`: Customer dimension table
- `fct_sales.sql`: Sales fact table with metrics

## Why DuckDB?
DuckDB was chosen for this POC because:
1. **Simplicity**: Single-file database, no server setup needed
2. **Performance**: Fast analytical queries on local data
3. **Integration**: Works well with Python and dbt
4. **Portability**: Easy to share and version control

## Getting Started

### Prerequisites
- Python 3.8+
- dbt-core
- dbt-duckdb
- Jupyter

### Setup
1. Create virtual environment:
```bash
python -m venv env_de_test
source env_de_test/Scripts/activate  # Windows
```

2. Install dependencies:
```bash
pip install dbt-core dbt-duckdb jupyter pandas matplotlib
```

3. Initialize project:
```bash
dbt init retail_dbt
```

### Running the Pipeline
1. Load bronze layer:
```bash
dbt seed
```

2. Run transformations (silver & gold):
```bash
dbt run
```

3. Test data quality:
```bash
dbt test
```

4. Generate documentation:
```bash
dbt docs generate
dbt docs serve
```

## Data Flow
```
Bronze Layer (Seeds/CSV)
        ↓
Silver Layer (Staging Views)
        ↓
Gold Layer (Mart Tables)
        ↓
Analytics Queries
```

## Key Features
- **Medallion Architecture**: Clear separation of concerns
- **Modular Design**: Separated staging and mart layers
- **Testing**: Data quality checks in `schema.yml`
- **Documentation**: Auto-generated data lineage
- **Version Control**: All transformations in SQL files
- **Reproducibility**: Automated pipeline in notebook

## Development Workflow
1. Edit models in `models/` directory
2. Test changes with `dbt run`
3. Add tests in `schema.yml`
4. Document changes
5. Commit to version control

## Project Configuration
Key files:
- `dbt_project.yml`: Project settings and model configurations
- `profiles.yml`: Database connection settings
- `schema.yml`: Model documentation and tests

## License
See LICENSE file for details.