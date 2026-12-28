```bash
grep -n 'LEGACY_DRIFT_FI067' /opt/idp/crossplane/app.yaml
sed -i 's|LEGACY_DRIFT_FI067|name: app-db|g' /opt/idp/crossplane/app.yaml
cat /opt/idp/crossplane/app.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/app.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI067`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
