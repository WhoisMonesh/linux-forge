```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/log.yaml
sed -i 's|deprecated_policy_val|team: log|g' /opt/idp/finops/log.yaml
cat /opt/idp/finops/log.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/log.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
