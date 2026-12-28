```bash
grep -n 'LEGACY_DRIFT_FI113' /opt/idp/crossplane/idx.yaml
sed -i 's|LEGACY_DRIFT_FI113|name: idx-db|g' /opt/idp/crossplane/idx.yaml
cat /opt/idp/crossplane/idx.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/idx.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI113`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
