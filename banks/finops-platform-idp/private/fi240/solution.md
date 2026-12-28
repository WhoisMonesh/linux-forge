```bash
grep -n 'LEGACY_DRIFT_FI240' /opt/idp/karpenter/inv.yaml
sed -i 's|LEGACY_DRIFT_FI240|name: pool-inv|g' /opt/idp/karpenter/inv.yaml
cat /opt/idp/karpenter/inv.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/inv.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI240`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
