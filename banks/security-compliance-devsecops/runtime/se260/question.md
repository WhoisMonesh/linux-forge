# HashiCorp Vault HCL: blob (vault)

Compliance scan reported a policy violation on **`HashiCorp Vault HCL: blob (vault)`**. A full configuration file is already staged at **`/etc/vault/policies/blob.hcl`**.

**Requirements:**
- Inspect the existing configuration in `/etc/vault/policies/blob.hcl` and remediate the misconfigured/drifted setting so that it enforces **`secret/data/blob/*`**.
- Preserve the rest of the existing file structure and verify the change before grading.
