```bash
grep -n 'LEGACY_DRIFT_FI066' /opt/idp/crossplane/api.yaml
sed -i 's|LEGACY_DRIFT_FI066|name: api-db|g' /opt/idp/crossplane/api.yaml
cat /opt/idp/crossplane/api.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/api.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI066`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
