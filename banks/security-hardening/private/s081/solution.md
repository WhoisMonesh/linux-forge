```bash
grep -n 'LEGACY_AUDIT_RULE_s081' /etc/audit/rules.d/sshd.rules
sed -i 's|LEGACY_AUDIT_RULE_s081|-w /etc/ssh/sshd_config -p wa -k sshd|g' /etc/audit/rules.d/sshd.rules
cat /etc/audit/rules.d/sshd.rules
```

**Root cause & fix:** The pre-staged file `/etc/audit/rules.d/sshd.rules` contained a drifted/misconfigured value (`LEGACY_AUDIT_RULE_s081`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
