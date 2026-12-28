#!/usr/bin/env bash
mkdir -p /opt/cloud/aws/iam
cat <<'EOF' > /opt/cloud/aws/iam/kernel.json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": [
        "s3:GetObject"
      ],
      "Resource": "arn_legacy_cl039"
    }
  ],
  "_meta": {
    "service": "aws-iam-least-privilege-poli",
    "environment": "production",
    "changeId": "cl039"
  }
}
EOF
