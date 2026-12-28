# HashiCorp Vault HCL: boot (vault)

Compliance scan reported a policy violation on **`HashiCorp Vault HCL: boot (vault)`**. A full configuration file is already staged at **`/etc/vault/policies/boot.hcl`**.

**Requirements:**
- Inspect the existing configuration in `/etc/vault/policies/boot.hcl` and remediate the misconfigured/drifted setting so that it enforces **`secret/data/boot/*`**.
- Preserve the rest of the existing file structure and verify the change before grading.
