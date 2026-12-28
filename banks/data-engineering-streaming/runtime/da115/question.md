# Spark Submit Wrapper: ing (spark)

Automated health/ops job **`Spark Submit Wrapper: ing (spark)`** is failing during execution in the `data-engineering-streaming` environment. A full configuration file is already staged at **`/opt/data/spark/run-ing.sh`**.

**Requirements:**
- Inspect the existing configuration in `/opt/data/spark/run-ing.sh` and remediate the misconfigured/drifted setting so that it enforces **`--name ing-job`**.
- Ensure `/opt/data/spark/run-ing.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
