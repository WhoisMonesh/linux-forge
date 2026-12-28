```bash
grep -n 'LEGACY_DRIFT_FI244' /opt/idp/karpenter/log.yaml
sed -i 's|LEGACY_DRIFT_FI244|name: pool-log|g' /opt/idp/karpenter/log.yaml
cat /opt/idp/karpenter/log.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/log.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI244`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
