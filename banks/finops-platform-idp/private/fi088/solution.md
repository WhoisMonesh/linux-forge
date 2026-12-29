```bash
grep -n 'deprecated_policy_val' /opt/idp/crossplane/cron.yaml
sed -i 's|deprecated_policy_val|name: cron-db|g' /opt/idp/crossplane/cron.yaml
cat /opt/idp/crossplane/cron.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/cron.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
