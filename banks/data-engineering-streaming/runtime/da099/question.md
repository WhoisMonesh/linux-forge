# Spark Submit Wrapper: fin (spark)

Automated health/ops job **`Spark Submit Wrapper: fin (spark)`** is failing during execution in the `data-engineering-streaming` environment. A full configuration file is already staged at **`/opt/data/spark/run-fin.sh`**.

**Requirements:**
- Inspect the existing configuration in `/opt/data/spark/run-fin.sh` and remediate the misconfigured/drifted setting so that it enforces **`--name fin-job`**.
- Ensure `/opt/data/spark/run-fin.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
