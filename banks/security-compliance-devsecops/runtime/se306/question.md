# HashiCorp Vault HCL: log (vault)

Compliance scan reported a policy violation on **`HashiCorp Vault HCL: log (vault)`**. A full configuration file is already staged at **`/etc/vault/policies/log.hcl`**.

**Requirements:**
- Inspect the existing configuration in `/etc/vault/policies/log.hcl` and remediate the misconfigured/drifted setting so that it enforces **`secret/data/log/*`**.
- Preserve the rest of the existing file structure and verify the change before grading.
