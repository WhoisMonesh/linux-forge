```bash
grep -n 'LEGACY_DRIFT_FI089' /opt/idp/crossplane/data.yaml
sed -i 's|LEGACY_DRIFT_FI089|name: data-db|g' /opt/idp/crossplane/data.yaml
cat /opt/idp/crossplane/data.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/data.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI089`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
