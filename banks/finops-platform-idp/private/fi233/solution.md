```bash
grep -n 'LEGACY_DRIFT_FI233' /opt/idp/karpenter/ha.yaml
sed -i 's|LEGACY_DRIFT_FI233|name: pool-ha|g' /opt/idp/karpenter/ha.yaml
cat /opt/idp/karpenter/ha.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/ha.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI233`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
