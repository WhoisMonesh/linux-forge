```bash
grep -n 'LEGACY_DRIFT_FI190' /opt/idp/karpenter/api.yaml
sed -i 's|LEGACY_DRIFT_FI190|name: pool-api|g' /opt/idp/karpenter/api.yaml
cat /opt/idp/karpenter/api.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/api.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI190`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
