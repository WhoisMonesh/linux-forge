```bash
grep -n 'LEGACY_DRIFT_FI070' /opt/idp/crossplane/auto.yaml
sed -i 's|LEGACY_DRIFT_FI070|name: auto-db|g' /opt/idp/crossplane/auto.yaml
cat /opt/idp/crossplane/auto.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/auto.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI070`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
