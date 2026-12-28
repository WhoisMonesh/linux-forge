```bash
grep -n 'LEGACY_DRIFT_FI228' /opt/idp/karpenter/geo.yaml
sed -i 's|LEGACY_DRIFT_FI228|name: pool-geo|g' /opt/idp/karpenter/geo.yaml
cat /opt/idp/karpenter/geo.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/geo.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI228`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
