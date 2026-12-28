```bash
grep -n 'LEGACY_DRIFT_FI093' /opt/idp/crossplane/edge.yaml
sed -i 's|LEGACY_DRIFT_FI093|name: edge-db|g' /opt/idp/crossplane/edge.yaml
cat /opt/idp/crossplane/edge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/edge.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI093`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
