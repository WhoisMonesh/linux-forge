# AWS IAM Least-Privilege Policy for drift

Configuration drift was detected during routine verification for **`AWS IAM Least-Privilege Policy for drift`**. A full configuration file is already staged at **`/opt/cloud/aws/iam/drift.json`**.

**Requirements:**
- Inspect the existing configuration in `/opt/cloud/aws/iam/drift.json` and remediate the misconfigured/drifted setting so that it enforces **`arn:aws:s3:::drift-bucket/*`**.
- Preserve the rest of the existing file structure and verify the change before grading.
