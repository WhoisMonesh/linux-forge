```bash
grep -n 'LEGACY_DRIFT_FI120' /opt/idp/crossplane/log.yaml
sed -i 's|LEGACY_DRIFT_FI120|name: log-db|g' /opt/idp/crossplane/log.yaml
cat /opt/idp/crossplane/log.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/log.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI120`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
