```bash
grep -n 'LEGACY_DRIFT_FI194' /opt/idp/karpenter/auto.yaml
sed -i 's|LEGACY_DRIFT_FI194|name: pool-auto|g' /opt/idp/karpenter/auto.yaml
cat /opt/idp/karpenter/auto.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/auto.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI194`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
