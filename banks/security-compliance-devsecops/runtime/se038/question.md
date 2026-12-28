# OPA Admission Policy: flag (opa)

Compliance scan reported a policy violation on **`OPA Admission Policy: flag (opa)`**. A full configuration file is already staged at **`/opt/devsec/opa/flag.rego`**.

**Requirements:**
- Inspect the existing configuration in `/opt/devsec/opa/flag.rego` and remediate the misconfigured/drifted setting so that it enforces **`package flag.authz`**.
- Preserve the rest of the existing file structure and verify the change before grading.
