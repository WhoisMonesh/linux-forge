```bash
grep -n 'arn_legacy_cl022' /opt/cloud/aws/iam/echo.json
sed -i 's|arn_legacy_cl022|arn:aws:s3:::echo-bucket/*|g' /opt/cloud/aws/iam/echo.json
cat /opt/cloud/aws/iam/echo.json
```

**Root cause & fix:** The pre-staged file `/opt/cloud/aws/iam/echo.json` contained a drifted/misconfigured value (`arn_legacy_cl022`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
