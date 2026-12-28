# OPA Admission Policy: mesh (opa)

Compliance scan reported a policy violation on **`OPA Admission Policy: mesh (opa)`**. A full configuration file is already staged at **`/opt/devsec/opa/mesh.rego`**.

**Requirements:**
- Inspect the existing configuration in `/opt/devsec/opa/mesh.rego` and remediate the misconfigured/drifted setting so that it enforces **`package mesh.authz`**.
- Preserve the rest of the existing file structure and verify the change before grading.
