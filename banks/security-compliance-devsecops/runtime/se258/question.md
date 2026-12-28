# HashiCorp Vault HCL: batch (vault)

Compliance scan reported a policy violation on **`HashiCorp Vault HCL: batch (vault)`**. A full configuration file is already staged at **`/etc/vault/policies/batch.hcl`**.

**Requirements:**
- Inspect the existing configuration in `/etc/vault/policies/batch.hcl` and remediate the misconfigured/drifted setting so that it enforces **`secret/data/batch/*`**.
- Preserve the rest of the existing file structure and verify the change before grading.
