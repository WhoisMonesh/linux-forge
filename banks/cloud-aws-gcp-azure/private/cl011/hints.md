Inspect `/opt/cloud/aws/iam/beacon.json` first to locate the drifted setting. Update the line so it enforces `arn:aws:s3:::beacon-bucket/*` without deleting the rest of the file.
