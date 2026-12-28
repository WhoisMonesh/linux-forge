# HashiCorp Vault HCL: meta (vault)

Compliance scan reported a policy violation on **`HashiCorp Vault HCL: meta (vault)`**. A full configuration file is already staged at **`/etc/vault/policies/meta.hcl`**.

**Requirements:**
- Inspect the existing configuration in `/etc/vault/policies/meta.hcl` and remediate the misconfigured/drifted setting so that it enforces **`secret/data/meta/*`**.
- Preserve the rest of the existing file structure and verify the change before grading.
