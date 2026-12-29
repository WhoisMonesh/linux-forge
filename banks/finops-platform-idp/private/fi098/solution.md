```bash
grep -n 'deprecated_policy_val' /opt/idp/crossplane/file.yaml
sed -i 's|deprecated_policy_val|name: file-db|g' /opt/idp/crossplane/file.yaml
cat /opt/idp/crossplane/file.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/file.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
