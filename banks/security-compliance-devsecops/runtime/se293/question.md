# HashiCorp Vault HCL: grpc (vault)

Compliance scan reported a policy violation on **`HashiCorp Vault HCL: grpc (vault)`**. A full configuration file is already staged at **`/etc/vault/policies/grpc.hcl`**.

**Requirements:**
- Inspect the existing configuration in `/etc/vault/policies/grpc.hcl` and remediate the misconfigured/drifted setting so that it enforces **`secret/data/grpc/*`**.
- Preserve the rest of the existing file structure and verify the change before grading.
