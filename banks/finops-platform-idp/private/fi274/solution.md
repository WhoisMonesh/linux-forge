```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/cron.yaml
sed -i 's|deprecated_policy_val|team: cron|g' /opt/idp/finops/cron.yaml
cat /opt/idp/finops/cron.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/cron.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
