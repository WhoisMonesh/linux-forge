#!/usr/bin/env bash
mkdir -p /opt/cloud/aws/iam
cat <<'EOF' > /opt/cloud/aws/iam/legacy.json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": [
        "s3:GetObject"
      ],
      "Resource": "arn_legacy_cl043"
    }
  ],
  "_meta": {
    "service": "aws-iam-least-privilege-poli",
    "environment": "production",
    "changeId": "cl043"
  }
}
EOF
