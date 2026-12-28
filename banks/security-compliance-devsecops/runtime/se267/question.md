# HashiCorp Vault HCL: cert (vault)

Compliance scan reported a policy violation on **`HashiCorp Vault HCL: cert (vault)`**. A full configuration file is already staged at **`/etc/vault/policies/cert.hcl`**.

**Requirements:**
- Inspect the existing configuration in `/etc/vault/policies/cert.hcl` and remediate the misconfigured/drifted setting so that it enforces **`secret/data/cert/*`**.
- Preserve the rest of the existing file structure and verify the change before grading.
