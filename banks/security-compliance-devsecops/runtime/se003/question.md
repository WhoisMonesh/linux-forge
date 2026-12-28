# OPA Admission Policy: alert (opa)

Compliance scan reported a policy violation on **`OPA Admission Policy: alert (opa)`**. A full configuration file is already staged at **`/opt/devsec/opa/alert.rego`**.

**Requirements:**
- Inspect the existing configuration in `/opt/devsec/opa/alert.rego` and remediate the misconfigured/drifted setting so that it enforces **`package alert.authz`**.
- Preserve the rest of the existing file structure and verify the change before grading.
