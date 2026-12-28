```bash
grep -n 'LEGACY_DRIFT_FI186' /opt/idp/keda/meta.yaml
sed -i 's|LEGACY_DRIFT_FI186|name: meta-scale|g' /opt/idp/keda/meta.yaml
cat /opt/idp/keda/meta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/meta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI186`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
