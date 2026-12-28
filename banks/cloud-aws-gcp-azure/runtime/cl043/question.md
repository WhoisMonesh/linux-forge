# AWS IAM Least-Privilege Policy for legacy

Configuration drift was detected during routine verification for **`AWS IAM Least-Privilege Policy for legacy`**. A full configuration file is already staged at **`/opt/cloud/aws/iam/legacy.json`**.

**Requirements:**
- Inspect the existing configuration in `/opt/cloud/aws/iam/legacy.json` and remediate the misconfigured/drifted setting so that it enforces **`arn:aws:s3:::legacy-bucket/*`**.
- Preserve the rest of the existing file structure and verify the change before grading.
