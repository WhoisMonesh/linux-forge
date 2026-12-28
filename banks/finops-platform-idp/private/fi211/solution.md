```bash
grep -n 'LEGACY_DRIFT_FI211' /opt/idp/karpenter/crm.yaml
sed -i 's|LEGACY_DRIFT_FI211|name: pool-crm|g' /opt/idp/karpenter/crm.yaml
cat /opt/idp/karpenter/crm.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/crm.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI211`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
