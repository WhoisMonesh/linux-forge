Inspect `/opt/cloud/aws/iam/cloud.json` first to locate the drifted setting. Update the line so it enforces `arn:aws:s3:::cloud-bucket/*` without deleting the rest of the file.
