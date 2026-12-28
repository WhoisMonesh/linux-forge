# HashiCorp Vault HCL: file (vault)

Compliance scan reported a policy violation on **`HashiCorp Vault HCL: file (vault)`**. A full configuration file is already staged at **`/etc/vault/policies/file.hcl`**.

**Requirements:**
- Inspect the existing configuration in `/etc/vault/policies/file.hcl` and remediate the misconfigured/drifted setting so that it enforces **`secret/data/file/*`**.
- Preserve the rest of the existing file structure and verify the change before grading.
