# TF Security Group: Private Redis SG

Configuration drift was detected during routine verification for **`TF Security Group: Private Redis SG`**. A full configuration file is already staged at **`/opt/terraform/security/sg_redis_priv.tf`**.

**Requirements:**
- Inspect the existing configuration in `/opt/terraform/security/sg_redis_priv.tf` and remediate the misconfigured/drifted setting so that it enforces **`from_port = 6379`**.
- Preserve the rest of the existing file structure and verify the change before grading.
