```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/git.yaml
sed -i 's|deprecated_policy_val|team: git|g' /opt/idp/finops/git.yaml
cat /opt/idp/finops/git.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/git.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
