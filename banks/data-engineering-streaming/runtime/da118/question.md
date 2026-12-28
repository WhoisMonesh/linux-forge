# Spark Submit Wrapper: key (spark)

Automated health/ops job **`Spark Submit Wrapper: key (spark)`** is failing during execution in the `data-engineering-streaming` environment. A full configuration file is already staged at **`/opt/data/spark/run-key.sh`**.

**Requirements:**
- Inspect the existing configuration in `/opt/data/spark/run-key.sh` and remediate the misconfigured/drifted setting so that it enforces **`--name key-job`**.
- Ensure `/opt/data/spark/run-key.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
