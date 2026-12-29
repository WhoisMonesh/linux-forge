```bash
grep -n 'deprecated_policy_val' /opt/idp/crossplane/ing.yaml
sed -i 's|deprecated_policy_val|name: ing-db|g' /opt/idp/crossplane/ing.yaml
cat /opt/idp/crossplane/ing.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/ing.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
