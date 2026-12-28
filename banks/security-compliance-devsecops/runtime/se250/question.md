# HashiCorp Vault HCL: adm (vault)

Compliance scan reported a policy violation on **`HashiCorp Vault HCL: adm (vault)`**. A full configuration file is already staged at **`/etc/vault/policies/adm.hcl`**.

**Requirements:**
- Inspect the existing configuration in `/etc/vault/policies/adm.hcl` and remediate the misconfigured/drifted setting so that it enforces **`secret/data/adm/*`**.
- Preserve the rest of the existing file structure and verify the change before grading.
