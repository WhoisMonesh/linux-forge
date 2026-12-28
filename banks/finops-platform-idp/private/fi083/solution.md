```bash
grep -n 'LEGACY_DRIFT_FI083' /opt/idp/crossplane/ci.yaml
sed -i 's|LEGACY_DRIFT_FI083|name: ci-db|g' /opt/idp/crossplane/ci.yaml
cat /opt/idp/crossplane/ci.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/ci.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI083`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
