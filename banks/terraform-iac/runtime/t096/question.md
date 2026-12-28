# TF Security Group: EKS Control Plane API SG

Configuration drift was detected during routine verification for **`TF Security Group: EKS Control Plane API SG`**. A full configuration file is already staged at **`/opt/terraform/security/sg_eks_api.tf`**.

**Requirements:**
- Inspect the existing configuration in `/opt/terraform/security/sg_eks_api.tf` and remediate the misconfigured/drifted setting so that it enforces **`from_port = 6443`**.
- Preserve the rest of the existing file structure and verify the change before grading.
