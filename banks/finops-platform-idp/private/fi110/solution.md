```bash
grep -n 'LEGACY_DRIFT_FI110' /opt/idp/crossplane/hook.yaml
sed -i 's|LEGACY_DRIFT_FI110|name: hook-db|g' /opt/idp/crossplane/hook.yaml
cat /opt/idp/crossplane/hook.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/hook.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI110`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
