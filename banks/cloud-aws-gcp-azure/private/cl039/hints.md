Inspect `/opt/cloud/aws/iam/kernel.json` first to locate the drifted setting. Update the line so it enforces `arn:aws:s3:::kernel-bucket/*` without deleting the rest of the file.
