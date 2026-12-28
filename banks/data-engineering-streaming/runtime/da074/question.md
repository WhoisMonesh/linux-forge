# Spark Submit Wrapper: blob (spark)

Automated health/ops job **`Spark Submit Wrapper: blob (spark)`** is failing during execution in the `data-engineering-streaming` environment. A full configuration file is already staged at **`/opt/data/spark/run-blob.sh`**.

**Requirements:**
- Inspect the existing configuration in `/opt/data/spark/run-blob.sh` and remediate the misconfigured/drifted setting so that it enforces **`--name blob-job`**.
- Ensure `/opt/data/spark/run-blob.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
