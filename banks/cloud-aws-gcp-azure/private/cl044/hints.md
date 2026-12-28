Inspect `/opt/cloud/aws/iam/lens.json` first to locate the drifted setting. Update the line so it enforces `arn:aws:s3:::lens-bucket/*` without deleting the rest of the file.
