```bash
grep -n 'LEGACY_DRIFT_FI072' /opt/idp/crossplane/batch.yaml
sed -i 's|LEGACY_DRIFT_FI072|name: batch-db|g' /opt/idp/crossplane/batch.yaml
cat /opt/idp/crossplane/batch.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/batch.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI072`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
