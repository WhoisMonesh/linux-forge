# AWS IAM Least-Privilege Policy for beacon

Configuration drift was detected during routine verification for **`AWS IAM Least-Privilege Policy for beacon`**. A full configuration file is already staged at **`/opt/cloud/aws/iam/beacon.json`**.

**Requirements:**
- Inspect the existing configuration in `/opt/cloud/aws/iam/beacon.json` and remediate the misconfigured/drifted setting so that it enforces **`arn:aws:s3:::beacon-bucket/*`**.
- Preserve the rest of the existing file structure and verify the change before grading.
