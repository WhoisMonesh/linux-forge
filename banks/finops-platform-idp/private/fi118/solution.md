```bash
grep -n 'deprecated_policy_val' /opt/idp/crossplane/key.yaml
sed -i 's|deprecated_policy_val|name: key-db|g' /opt/idp/crossplane/key.yaml
cat /opt/idp/crossplane/key.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/key.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
