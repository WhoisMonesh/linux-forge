```bash
grep -n 'LEGACY_DRIFT_FI197' /opt/idp/karpenter/bill.yaml
sed -i 's|LEGACY_DRIFT_FI197|name: pool-bill|g' /opt/idp/karpenter/bill.yaml
cat /opt/idp/karpenter/bill.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/bill.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI197`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
