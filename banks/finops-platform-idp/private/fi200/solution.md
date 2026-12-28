```bash
grep -n 'LEGACY_DRIFT_FI200' /opt/idp/karpenter/bus.yaml
sed -i 's|LEGACY_DRIFT_FI200|name: pool-bus|g' /opt/idp/karpenter/bus.yaml
cat /opt/idp/karpenter/bus.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/bus.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI200`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
