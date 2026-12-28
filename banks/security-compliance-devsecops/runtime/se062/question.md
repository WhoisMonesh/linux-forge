# OPA Admission Policy: meta (opa)

Compliance scan reported a policy violation on **`OPA Admission Policy: meta (opa)`**. A full configuration file is already staged at **`/opt/devsec/opa/meta.rego`**.

**Requirements:**
- Inspect the existing configuration in `/opt/devsec/opa/meta.rego` and remediate the misconfigured/drifted setting so that it enforces **`package meta.authz`**.
- Preserve the rest of the existing file structure and verify the change before grading.
