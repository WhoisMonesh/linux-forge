```bash
grep -n 'LEGACY_DRIFT_FI188' /opt/idp/karpenter/adm.yaml
sed -i 's|LEGACY_DRIFT_FI188|name: pool-adm|g' /opt/idp/karpenter/adm.yaml
cat /opt/idp/karpenter/adm.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/adm.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI188`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
