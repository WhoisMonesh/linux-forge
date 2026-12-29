```bash
grep -n 'deprecated_policy_val' /opt/idp/crossplane/mail.yaml
sed -i 's|deprecated_policy_val|name: mail-db|g' /opt/idp/crossplane/mail.yaml
cat /opt/idp/crossplane/mail.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/mail.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
