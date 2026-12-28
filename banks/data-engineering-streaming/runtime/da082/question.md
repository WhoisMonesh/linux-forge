# Spark Submit Wrapper: chat (spark)

Automated health/ops job **`Spark Submit Wrapper: chat (spark)`** is failing during execution in the `data-engineering-streaming` environment. A full configuration file is already staged at **`/opt/data/spark/run-chat.sh`**.

**Requirements:**
- Inspect the existing configuration in `/opt/data/spark/run-chat.sh` and remediate the misconfigured/drifted setting so that it enforces **`--name chat-job`**.
- Ensure `/opt/data/spark/run-chat.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
