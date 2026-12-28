# TF Security Group: Bastion-Restricted SSH SG

Compliance scan reported a policy violation on **`TF Security Group: Bastion-Restricted SSH SG`**. A full configuration file is already staged at **`/opt/terraform/security/sg_ssh_bastion.tf`**.

**Requirements:**
- Inspect the existing configuration in `/opt/terraform/security/sg_ssh_bastion.tf` and remediate the misconfigured/drifted setting so that it enforces **`from_port = 22`**.
- Preserve the rest of the existing file structure and verify the change before grading.
