# AWS IAM Least-Privilege Policy for nova

Configuration drift was detected during routine verification for **`AWS IAM Least-Privilege Policy for nova`**. A full configuration file is already staged at **`/opt/cloud/aws/iam/nova.json`**.

**Requirements:**
- Inspect the existing configuration in `/opt/cloud/aws/iam/nova.json` and remediate the misconfigured/drifted setting so that it enforces **`arn:aws:s3:::nova-bucket/*`**.
- Preserve the rest of the existing file structure and verify the change before grading.
