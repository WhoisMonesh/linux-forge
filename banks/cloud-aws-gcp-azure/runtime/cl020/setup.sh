#!/usr/bin/env bash
mkdir -p /opt/cloud/aws/iam
cat <<'EOF' > /opt/cloud/aws/iam/crown.json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": [
        "s3:GetObject"
      ],
      "Resource": "arn_legacy_cl020"
    }
  ],
  "_meta": {
    "service": "aws-iam-least-privilege-poli",
    "environment": "production",
    "changeId": "cl020"
  }
}
EOF
