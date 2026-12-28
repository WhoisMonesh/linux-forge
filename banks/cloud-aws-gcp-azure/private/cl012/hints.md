Inspect `/opt/cloud/aws/iam/bridge.json` first to locate the drifted setting. Update the line so it enforces `arn:aws:s3:::bridge-bucket/*` without deleting the rest of the file.
