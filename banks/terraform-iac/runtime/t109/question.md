# TF Security Group: Internal DNS SG

Configuration drift was detected during routine verification for **`TF Security Group: Internal DNS SG`**. A full configuration file is already staged at **`/opt/terraform/security/sg_dns_53.tf`**.

**Requirements:**
- Inspect the existing configuration in `/opt/terraform/security/sg_dns_53.tf` and remediate the misconfigured/drifted setting so that it enforces **`from_port = 53`**.
- Preserve the rest of the existing file structure and verify the change before grading.
