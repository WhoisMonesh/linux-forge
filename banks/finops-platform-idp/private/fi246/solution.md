```bash
grep -n 'LEGACY_DRIFT_FI246' /opt/idp/karpenter/map.yaml
sed -i 's|LEGACY_DRIFT_FI246|name: pool-map|g' /opt/idp/karpenter/map.yaml
cat /opt/idp/karpenter/map.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/map.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI246`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
