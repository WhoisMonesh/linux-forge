Inspect `/opt/cloud/aws/iam/node.json` first to locate the drifted setting. Update the line so it enforces `arn:aws:s3:::node-bucket/*` without deleting the rest of the file.
