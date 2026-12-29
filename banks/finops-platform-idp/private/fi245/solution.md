```bash
grep -n 'deprecated_policy_val' /opt/idp/karpenter/mail.yaml
sed -i 's|deprecated_policy_val|name: pool-mail|g' /opt/idp/karpenter/mail.yaml
cat /opt/idp/karpenter/mail.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/mail.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
