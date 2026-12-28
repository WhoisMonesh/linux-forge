```bash
grep -n 'LEGACY_DRIFT_FI097' /opt/idp/crossplane/fed.yaml
sed -i 's|LEGACY_DRIFT_FI097|name: fed-db|g' /opt/idp/crossplane/fed.yaml
cat /opt/idp/crossplane/fed.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/fed.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI097`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
