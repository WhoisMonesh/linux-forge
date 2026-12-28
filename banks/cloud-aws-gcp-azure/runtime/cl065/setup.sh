#!/usr/bin/env bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/epsilon-lifecycle.json
{
  "Rules": [
    {
      "ID": "LEGACY_DRIFT_CL065",
      "Status": "Enabled",
      "Expiration": {
        "Days": 90
      }
    }
  ],
  "_meta": {
    "service": "aws-s3-lifecycle-policy-for-",
    "environment": "production",
    "changeId": "cl065"
  }
}
EOF
