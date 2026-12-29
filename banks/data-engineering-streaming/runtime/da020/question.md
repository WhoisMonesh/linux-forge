# [Post-Deploy Regression] Airflow DAG Python: chat (airflow)

Following the latest release window, canary verification caught a regression on **Airflow DAG Python: chat (airflow)** (`DA020`).

- **Host / File:** `/opt/data/airflow/dags/chat_dag.py`
- **Expected baseline:** **`chat_pipeline`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/airflow/dags/chat_dag.py` without replacing the entire file with a stub.
- Restore **`chat_pipeline`** and confirm the configuration parses cleanly.
