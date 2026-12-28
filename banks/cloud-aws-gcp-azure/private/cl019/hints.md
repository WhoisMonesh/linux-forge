Inspect `/opt/cloud/aws/iam/core.json` first to locate the drifted setting. Update the line so it enforces `arn:aws:s3:::core-bucket/*` without deleting the rest of the file.
