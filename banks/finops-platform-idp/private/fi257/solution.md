```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/bak.yaml
sed -i 's|deprecated_policy_val|team: bak|g' /opt/idp/finops/bak.yaml
cat /opt/idp/finops/bak.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/bak.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
