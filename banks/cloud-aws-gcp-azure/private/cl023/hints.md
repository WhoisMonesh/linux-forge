Inspect `/opt/cloud/aws/iam/edge.json` first to locate the drifted setting. Update the line so it enforces `arn:aws:s3:::edge-bucket/*` without deleting the rest of the file.
