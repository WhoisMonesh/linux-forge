# HashiCorp Vault HCL: core (vault)

Compliance scan reported a policy violation on **`HashiCorp Vault HCL: core (vault)`**. A full configuration file is already staged at **`/etc/vault/policies/core.hcl`**.

**Requirements:**
- Inspect the existing configuration in `/etc/vault/policies/core.hcl` and remediate the misconfigured/drifted setting so that it enforces **`secret/data/core/*`**.
- Preserve the rest of the existing file structure and verify the change before grading.
