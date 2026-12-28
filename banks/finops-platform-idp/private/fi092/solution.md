```bash
grep -n 'LEGACY_DRIFT_FI092' /opt/idp/crossplane/docs.yaml
sed -i 's|LEGACY_DRIFT_FI092|name: docs-db|g' /opt/idp/crossplane/docs.yaml
cat /opt/idp/crossplane/docs.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/docs.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI092`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
