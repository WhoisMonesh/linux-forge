Inspect `/opt/cloud/aws/iam/nova.json` first to locate the drifted setting. Update the line so it enforces `arn:aws:s3:::nova-bucket/*` without deleting the rest of the file.
