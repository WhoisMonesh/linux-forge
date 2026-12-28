```bash
grep -n 'LEGACY_DRIFT_FI204' /opt/idp/karpenter/cdn.yaml
sed -i 's|LEGACY_DRIFT_FI204|name: pool-cdn|g' /opt/idp/karpenter/cdn.yaml
cat /opt/idp/karpenter/cdn.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/cdn.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI204`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
