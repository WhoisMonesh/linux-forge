```bash
grep -n 'deprecated_policy_val' /opt/idp/crossplane/idx.yaml
sed -i 's|deprecated_policy_val|name: idx-db|g' /opt/idp/crossplane/idx.yaml
cat /opt/idp/crossplane/idx.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/idx.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
