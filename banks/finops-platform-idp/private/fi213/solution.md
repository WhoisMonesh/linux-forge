```bash
grep -n 'LEGACY_DRIFT_FI213' /opt/idp/karpenter/data.yaml
sed -i 's|LEGACY_DRIFT_FI213|name: pool-data|g' /opt/idp/karpenter/data.yaml
cat /opt/idp/karpenter/data.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/data.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI213`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
