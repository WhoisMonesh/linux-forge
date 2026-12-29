```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/boot.yaml
sed -i 's|deprecated_policy_val|team: boot|g' /opt/idp/finops/boot.yaml
cat /opt/idp/finops/boot.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/boot.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
