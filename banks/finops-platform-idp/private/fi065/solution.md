```bash
grep -n 'LEGACY_DRIFT_FI065' /opt/idp/crossplane/alert.yaml
sed -i 's|LEGACY_DRIFT_FI065|name: alert-db|g' /opt/idp/crossplane/alert.yaml
cat /opt/idp/crossplane/alert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/alert.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI065`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
