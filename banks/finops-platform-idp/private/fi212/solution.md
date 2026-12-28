```bash
grep -n 'LEGACY_DRIFT_FI212' /opt/idp/karpenter/cron.yaml
sed -i 's|LEGACY_DRIFT_FI212|name: pool-cron|g' /opt/idp/karpenter/cron.yaml
cat /opt/idp/karpenter/cron.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/cron.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI212`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
