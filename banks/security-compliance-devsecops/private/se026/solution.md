```bash
grep -n 'package legacy_se026' /opt/devsec/opa/cron.rego
sed -i 's|package legacy_se026|package cron.authz|g' /opt/devsec/opa/cron.rego
cat /opt/devsec/opa/cron.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/cron.rego` contained a drifted/misconfigured value (`package legacy_se026`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
