Inspect `/opt/cloud/aws/iam/forge.json` first to locate the drifted setting. Update the line so it enforces `arn:aws:s3:::forge-bucket/*` without deleting the rest of the file.
