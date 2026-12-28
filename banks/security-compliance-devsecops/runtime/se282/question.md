# HashiCorp Vault HCL: exp (vault)

Compliance scan reported a policy violation on **`HashiCorp Vault HCL: exp (vault)`**. A full configuration file is already staged at **`/etc/vault/policies/exp.hcl`**.

**Requirements:**
- Inspect the existing configuration in `/etc/vault/policies/exp.hcl` and remediate the misconfigured/drifted setting so that it enforces **`secret/data/exp/*`**.
- Preserve the rest of the existing file structure and verify the change before grading.
