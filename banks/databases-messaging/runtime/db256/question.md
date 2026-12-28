# Elasticsearch Config: audit (elastic)

Compliance scan reported a policy violation on **`Elasticsearch Config: audit (elastic)`**. A full configuration file is already staged at **`/etc/elasticsearch/conf.d/audit.yml`**.

**Requirements:**
- Inspect the existing configuration in `/etc/elasticsearch/conf.d/audit.yml` and remediate the misconfigured/drifted setting so that it enforces **`network.host: 127.0.0.1`**.
- Preserve the rest of the existing file structure and verify the change before grading.
