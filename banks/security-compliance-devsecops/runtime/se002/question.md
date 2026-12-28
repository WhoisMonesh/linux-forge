# OPA Admission Policy: adm (opa)

Compliance scan reported a policy violation on **`OPA Admission Policy: adm (opa)`**. A full configuration file is already staged at **`/opt/devsec/opa/adm.rego`**.

**Requirements:**
- Inspect the existing configuration in `/opt/devsec/opa/adm.rego` and remediate the misconfigured/drifted setting so that it enforces **`package adm.authz`**.
- Preserve the rest of the existing file structure and verify the change before grading.
