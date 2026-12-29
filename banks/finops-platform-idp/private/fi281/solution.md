```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/evt.yaml
sed -i 's|deprecated_policy_val|team: evt|g' /opt/idp/finops/evt.yaml
cat /opt/idp/finops/evt.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/evt.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
