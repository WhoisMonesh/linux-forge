# Spark Submit Wrapper: cdn (spark)

Automated health/ops job **`Spark Submit Wrapper: cdn (spark)`** is failing during execution in the `data-engineering-streaming` environment. A full configuration file is already staged at **`/opt/data/spark/run-cdn.sh`**.

**Requirements:**
- Inspect the existing configuration in `/opt/data/spark/run-cdn.sh` and remediate the misconfigured/drifted setting so that it enforces **`--name cdn-job`**.
- Ensure `/opt/data/spark/run-cdn.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
