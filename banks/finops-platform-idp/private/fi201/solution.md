```bash
grep -n 'LEGACY_DRIFT_FI201' /opt/idp/karpenter/cache.yaml
sed -i 's|LEGACY_DRIFT_FI201|name: pool-cache|g' /opt/idp/karpenter/cache.yaml
cat /opt/idp/karpenter/cache.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/cache.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI201`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
