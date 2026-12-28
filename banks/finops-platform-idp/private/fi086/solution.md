```bash
grep -n 'LEGACY_DRIFT_FI086' /opt/idp/crossplane/core.yaml
sed -i 's|LEGACY_DRIFT_FI086|name: core-db|g' /opt/idp/crossplane/core.yaml
cat /opt/idp/crossplane/core.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/core.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI086`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
