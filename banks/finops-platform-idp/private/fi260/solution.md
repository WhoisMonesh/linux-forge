```bash
grep -n 'LEGACY_DRIFT_FI260' /opt/idp/finops/blob.yaml
sed -i 's|LEGACY_DRIFT_FI260|team: blob|g' /opt/idp/finops/blob.yaml
cat /opt/idp/finops/blob.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/blob.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI260`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
