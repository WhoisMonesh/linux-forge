# OPA Admission Policy: batch (opa)

Compliance scan reported a policy violation on **`OPA Admission Policy: batch (opa)`**. A full configuration file is already staged at **`/opt/devsec/opa/batch.rego`**.

**Requirements:**
- Inspect the existing configuration in `/opt/devsec/opa/batch.rego` and remediate the misconfigured/drifted setting so that it enforces **`package batch.authz`**.
- Preserve the rest of the existing file structure and verify the change before grading.
