```bash
grep -n 'LEGACY_DRIFT_FI124' /opt/idp/crossplane/meta.yaml
sed -i 's|LEGACY_DRIFT_FI124|name: meta-db|g' /opt/idp/crossplane/meta.yaml
cat /opt/idp/crossplane/meta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/meta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI124`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
