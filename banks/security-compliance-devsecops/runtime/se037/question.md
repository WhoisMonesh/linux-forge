# OPA Admission Policy: fin (opa)

Compliance scan reported a policy violation on **`OPA Admission Policy: fin (opa)`**. A full configuration file is already staged at **`/opt/devsec/opa/fin.rego`**.

**Requirements:**
- Inspect the existing configuration in `/opt/devsec/opa/fin.rego` and remediate the misconfigured/drifted setting so that it enforces **`package fin.authz`**.
- Preserve the rest of the existing file structure and verify the change before grading.
