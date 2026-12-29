```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/hook.yaml
sed -i 's|deprecated_policy_val|team: hook|g' /opt/idp/finops/hook.yaml
cat /opt/idp/finops/hook.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/hook.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
