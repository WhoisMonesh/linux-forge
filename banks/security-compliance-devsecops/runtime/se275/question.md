# HashiCorp Vault HCL: data (vault)

Compliance scan reported a policy violation on **`HashiCorp Vault HCL: data (vault)`**. A full configuration file is already staged at **`/etc/vault/policies/data.hcl`**.

**Requirements:**
- Inspect the existing configuration in `/etc/vault/policies/data.hcl` and remediate the misconfigured/drifted setting so that it enforces **`secret/data/data/*`**.
- Preserve the rest of the existing file structure and verify the change before grading.
