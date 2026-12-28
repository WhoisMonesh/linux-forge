```bash
grep -n 'LEGACY_DRIFT_FI192' /opt/idp/karpenter/arch.yaml
sed -i 's|LEGACY_DRIFT_FI192|name: pool-arch|g' /opt/idp/karpenter/arch.yaml
cat /opt/idp/karpenter/arch.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/arch.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI192`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
