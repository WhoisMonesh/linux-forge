# OPA Admission Policy: hook (opa)

Compliance scan reported a policy violation on **`OPA Admission Policy: hook (opa)`**. A full configuration file is already staged at **`/opt/devsec/opa/hook.rego`**.

**Requirements:**
- Inspect the existing configuration in `/opt/devsec/opa/hook.rego` and remediate the misconfigured/drifted setting so that it enforces **`package hook.authz`**.
- Preserve the rest of the existing file structure and verify the change before grading.
