```bash
grep -n 'LEGACY_DRIFT_FI214' /opt/idp/karpenter/db.yaml
sed -i 's|LEGACY_DRIFT_FI214|name: pool-db|g' /opt/idp/karpenter/db.yaml
cat /opt/idp/karpenter/db.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/db.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI214`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
