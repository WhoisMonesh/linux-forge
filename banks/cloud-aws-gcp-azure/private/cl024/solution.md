```bash
grep -n 'arn_legacy_cl024' /opt/cloud/aws/iam/ember.json
sed -i 's|arn_legacy_cl024|arn:aws:s3:::ember-bucket/*|g' /opt/cloud/aws/iam/ember.json
cat /opt/cloud/aws/iam/ember.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/ember.json` contained a drifted/misconfigured value (`arn_legacy_cl024`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
