#!/usr/bin/env bash
mkdir -p /opt/cloud/aws/iam
cat <<'EOF' > /opt/cloud/aws/iam/comet.json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": [
        "s3:GetObject"
      ],
      "Resource": "arn_legacy_cl018"
    }
  ],
  "_meta": {
    "service": "aws-iam-least-privilege-poli",
    "environment": "production",
    "changeId": "cl018"
  }
}
EOF
