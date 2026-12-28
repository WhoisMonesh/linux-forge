```bash
grep -n 'LEGACY_DRIFT_SE088' /opt/devsec/kyverno/cron.yaml
sed -i 's|LEGACY_DRIFT_SE088|name: enforce-cron|g' /opt/devsec/kyverno/cron.yaml
cat /opt/devsec/kyverno/cron.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/cron.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE088`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
