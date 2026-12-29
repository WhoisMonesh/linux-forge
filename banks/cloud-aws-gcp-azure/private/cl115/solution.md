```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/aws/s3/oasis-lifecycle.json
sed -i 's|temp-lifecycle-rule|expire-oasis|g' /opt/cloud/aws/s3/oasis-lifecycle.json
cat /opt/cloud/aws/s3/oasis-lifecycle.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/s3/oasis-lifecycle.json` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
