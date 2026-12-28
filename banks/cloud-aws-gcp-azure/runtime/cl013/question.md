# AWS IAM Least-Privilege Policy for carbon

Configuration drift was detected during routine verification for **`AWS IAM Least-Privilege Policy for carbon`**. A full configuration file is already staged at **`/opt/cloud/aws/iam/carbon.json`**.

**Requirements:**
- Inspect the existing configuration in `/opt/cloud/aws/iam/carbon.json` and remediate the misconfigured/drifted setting so that it enforces **`arn:aws:s3:::carbon-bucket/*`**.
- Preserve the rest of the existing file structure and verify the change before grading.
