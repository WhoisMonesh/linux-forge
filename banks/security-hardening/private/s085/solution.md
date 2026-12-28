```bash
grep -n 'LEGACY_AUDIT_RULE_s085' /etc/audit/rules.d/pam.rules
sed -i 's|LEGACY_AUDIT_RULE_s085|-w /etc/pam.d/ -p wa -k pam|g' /etc/audit/rules.d/pam.rules
cat /etc/audit/rules.d/pam.rules
```

**Root cause & fix:** The pre-staged file `/etc/audit/rules.d/pam.rules` contained a drifted/misconfigured value (`LEGACY_AUDIT_RULE_s085`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
