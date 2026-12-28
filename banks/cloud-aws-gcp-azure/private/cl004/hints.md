Inspect `/opt/cloud/aws/iam/delta.json` first to locate the drifted setting. Update the line so it enforces `arn:aws:s3:::delta-bucket/*` without deleting the rest of the file.
