```bash
grep -n 'LEGACY_DRIFT_FI224' /opt/idp/karpenter/flag.yaml
sed -i 's|LEGACY_DRIFT_FI224|name: pool-flag|g' /opt/idp/karpenter/flag.yaml
cat /opt/idp/karpenter/flag.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/flag.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI224`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
