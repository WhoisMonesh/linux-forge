Inspect `/opt/cloud/aws/iam/legacy.json` first to locate the drifted setting. Update the line so it enforces `arn:aws:s3:::legacy-bucket/*` without deleting the rest of the file.
