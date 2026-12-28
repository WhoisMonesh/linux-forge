# HashiCorp Vault HCL: iam (vault)

Compliance scan reported a policy violation on **`HashiCorp Vault HCL: iam (vault)`**. A full configuration file is already staged at **`/etc/vault/policies/iam.hcl`**.

**Requirements:**
- Inspect the existing configuration in `/etc/vault/policies/iam.hcl` and remediate the misconfigured/drifted setting so that it enforces **`secret/data/iam/*`**.
- Preserve the rest of the existing file structure and verify the change before grading.
