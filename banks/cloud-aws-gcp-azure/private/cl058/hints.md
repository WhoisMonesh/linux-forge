Inspect `/opt/cloud/aws/iam/origin.json` first to locate the drifted setting. Update the line so it enforces `arn:aws:s3:::origin-bucket/*` without deleting the rest of the file.
