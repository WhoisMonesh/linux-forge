```bash
grep -n 'LEGACY_DRIFT_FI074' /opt/idp/crossplane/blob.yaml
sed -i 's|LEGACY_DRIFT_FI074|name: blob-db|g' /opt/idp/crossplane/blob.yaml
cat /opt/idp/crossplane/blob.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/blob.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI074`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
