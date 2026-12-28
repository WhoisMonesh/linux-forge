```bash
grep -n 'LEGACY_DRIFT_FI143' /opt/idp/keda/cert.yaml
sed -i 's|LEGACY_DRIFT_FI143|name: cert-scale|g' /opt/idp/keda/cert.yaml
cat /opt/idp/keda/cert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/cert.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI143`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
