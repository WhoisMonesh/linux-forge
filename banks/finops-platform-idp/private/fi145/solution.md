```bash
grep -n 'LEGACY_DRIFT_FI145' /opt/idp/keda/ci.yaml
sed -i 's|LEGACY_DRIFT_FI145|name: ci-scale|g' /opt/idp/keda/ci.yaml
cat /opt/idp/keda/ci.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/ci.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI145`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
