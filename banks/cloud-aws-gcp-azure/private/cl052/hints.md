Inspect `/opt/cloud/aws/iam/nimbus.json` first to locate the drifted setting. Update the line so it enforces `arn:aws:s3:::nimbus-bucket/*` without deleting the rest of the file.
