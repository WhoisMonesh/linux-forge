```bash
grep -n 'LEGACY_DRIFT_FI227' /opt/idp/karpenter/fw.yaml
sed -i 's|LEGACY_DRIFT_FI227|name: pool-fw|g' /opt/idp/karpenter/fw.yaml
cat /opt/idp/karpenter/fw.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/fw.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI227`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
