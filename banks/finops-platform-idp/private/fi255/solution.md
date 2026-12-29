```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/auth.yaml
sed -i 's|deprecated_policy_val|team: auth|g' /opt/idp/finops/auth.yaml
cat /opt/idp/finops/auth.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/auth.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
