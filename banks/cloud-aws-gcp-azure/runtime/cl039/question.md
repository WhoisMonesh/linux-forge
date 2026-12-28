# AWS IAM Least-Privilege Policy for kernel

Configuration drift was detected during routine verification for **`AWS IAM Least-Privilege Policy for kernel`**. A full configuration file is already staged at **`/opt/cloud/aws/iam/kernel.json`**.

**Requirements:**
- Inspect the existing configuration in `/opt/cloud/aws/iam/kernel.json` and remediate the misconfigured/drifted setting so that it enforces **`arn:aws:s3:::kernel-bucket/*`**.
- Preserve the rest of the existing file structure and verify the change before grading.
