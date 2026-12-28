Inspect `/opt/cloud/aws/iam/harbor.json` first to locate the drifted setting. Update the line so it enforces `arn:aws:s3:::harbor-bucket/*` without deleting the rest of the file.
