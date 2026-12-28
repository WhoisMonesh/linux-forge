```bash
grep -n 'LEGACY_DRIFT_FI118' /opt/idp/crossplane/key.yaml
sed -i 's|LEGACY_DRIFT_FI118|name: key-db|g' /opt/idp/crossplane/key.yaml
cat /opt/idp/crossplane/key.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/key.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI118`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
