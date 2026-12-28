# HashiCorp Vault HCL: kiosk (vault)

Compliance scan reported a policy violation on **`HashiCorp Vault HCL: kiosk (vault)`**. A full configuration file is already staged at **`/etc/vault/policies/kiosk.hcl`**.

**Requirements:**
- Inspect the existing configuration in `/etc/vault/policies/kiosk.hcl` and remediate the misconfigured/drifted setting so that it enforces **`secret/data/kiosk/*`**.
- Preserve the rest of the existing file structure and verify the change before grading.
