# HashiCorp Vault HCL: auth (vault)

Compliance scan reported a policy violation on **`HashiCorp Vault HCL: auth (vault)`**. A full configuration file is already staged at **`/etc/vault/policies/auth.hcl`**.

**Requirements:**
- Inspect the existing configuration in `/etc/vault/policies/auth.hcl` and remediate the misconfigured/drifted setting so that it enforces **`secret/data/auth/*`**.
- Preserve the rest of the existing file structure and verify the change before grading.
