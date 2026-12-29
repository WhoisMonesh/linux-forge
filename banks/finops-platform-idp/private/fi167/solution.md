```bash
grep -n 'deprecated_policy_val' /opt/idp/keda/git.yaml
sed -i 's|deprecated_policy_val|name: git-scale|g' /opt/idp/keda/git.yaml
cat /opt/idp/keda/git.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/git.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
