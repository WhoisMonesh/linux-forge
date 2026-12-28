# HashiCorp Vault HCL: map (vault)

Compliance scan reported a policy violation on **`HashiCorp Vault HCL: map (vault)`**. A full configuration file is already staged at **`/etc/vault/policies/map.hcl`**.

**Requirements:**
- Inspect the existing configuration in `/etc/vault/policies/map.hcl` and remediate the misconfigured/drifted setting so that it enforces **`secret/data/map/*`**.
- Preserve the rest of the existing file structure and verify the change before grading.
