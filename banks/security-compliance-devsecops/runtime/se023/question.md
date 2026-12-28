# OPA Admission Policy: cms (opa)

Compliance scan reported a policy violation on **`OPA Admission Policy: cms (opa)`**. A full configuration file is already staged at **`/opt/devsec/opa/cms.rego`**.

**Requirements:**
- Inspect the existing configuration in `/opt/devsec/opa/cms.rego` and remediate the misconfigured/drifted setting so that it enforces **`package cms.authz`**.
- Preserve the rest of the existing file structure and verify the change before grading.
