# TF Security Group: Private MySQL SG

Configuration drift was detected during routine verification for **`TF Security Group: Private MySQL SG`**. A full configuration file is already staged at **`/opt/terraform/security/sg_mysql_priv.tf`**.

**Requirements:**
- Inspect the existing configuration in `/opt/terraform/security/sg_mysql_priv.tf` and remediate the misconfigured/drifted setting so that it enforces **`from_port = 3306`**.
- Preserve the rest of the existing file structure and verify the change before grading.
