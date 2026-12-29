```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/aws/s3/mercury-lifecycle.json
sed -i 's|temp-lifecycle-rule|expire-mercury|g' /opt/cloud/aws/s3/mercury-lifecycle.json
cat /opt/cloud/aws/s3/mercury-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/mercury-lifecycle.json` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
