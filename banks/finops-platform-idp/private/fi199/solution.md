```bash
grep -n 'LEGACY_DRIFT_FI199' /opt/idp/karpenter/boot.yaml
sed -i 's|LEGACY_DRIFT_FI199|name: pool-boot|g' /opt/idp/karpenter/boot.yaml
cat /opt/idp/karpenter/boot.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/boot.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI199`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
