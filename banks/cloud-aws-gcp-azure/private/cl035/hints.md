Inspect `/opt/cloud/aws/iam/horizon.json` first to locate the drifted setting. Update the line so it enforces `arn:aws:s3:::horizon-bucket/*` without deleting the rest of the file.
