```bash
grep -n 'LEGACY_AUDIT_RULE_s083' /etc/audit/rules.d/hosts.rules
sed -i 's|LEGACY_AUDIT_RULE_s083|-w /etc/hosts -p wa -k network|g' /etc/audit/rules.d/hosts.rules
cat /etc/audit/rules.d/hosts.rules
```

**Root cause & fix:** The pre-staged file `/etc/audit/rules.d/hosts.rules` contained a drifted/misconfigured value (`LEGACY_AUDIT_RULE_s083`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
