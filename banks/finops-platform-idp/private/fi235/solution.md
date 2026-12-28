```bash
grep -n 'LEGACY_DRIFT_FI235' /opt/idp/karpenter/hr.yaml
sed -i 's|LEGACY_DRIFT_FI235|name: pool-hr|g' /opt/idp/karpenter/hr.yaml
cat /opt/idp/karpenter/hr.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/hr.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI235`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
