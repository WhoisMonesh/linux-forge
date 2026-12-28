```bash
grep -n 'LEGACY_DRIFT_FI155' /opt/idp/keda/edge.yaml
sed -i 's|LEGACY_DRIFT_FI155|name: edge-scale|g' /opt/idp/keda/edge.yaml
cat /opt/idp/keda/edge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/edge.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI155`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
