# HashiCorp Vault HCL: auto (vault)

Compliance scan reported a policy violation on **`HashiCorp Vault HCL: auto (vault)`**. A full configuration file is already staged at **`/etc/vault/policies/auto.hcl`**.

**Requirements:**
- Inspect the existing configuration in `/etc/vault/policies/auto.hcl` and remediate the misconfigured/drifted setting so that it enforces **`secret/data/auto/*`**.
- Preserve the rest of the existing file structure and verify the change before grading.
