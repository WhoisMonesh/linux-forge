# HashiCorp Vault HCL: app (vault)

Compliance scan reported a policy violation on **`HashiCorp Vault HCL: app (vault)`**. A full configuration file is already staged at **`/etc/vault/policies/app.hcl`**.

**Requirements:**
- Inspect the existing configuration in `/etc/vault/policies/app.hcl` and remediate the misconfigured/drifted setting so that it enforces **`secret/data/app/*`**.
- Preserve the rest of the existing file structure and verify the change before grading.
