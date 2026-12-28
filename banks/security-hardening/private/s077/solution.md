```bash
grep -n 'LEGACY_AUDIT_RULE_s077' /etc/audit/rules.d/shadow.rules
sed -i 's|LEGACY_AUDIT_RULE_s077|-w /etc/shadow -p wa -k shadow|g' /etc/audit/rules.d/shadow.rules
cat /etc/audit/rules.d/shadow.rules
```

**Root cause & fix:** The pre-staged file `/etc/audit/rules.d/shadow.rules` contained a drifted/misconfigured value (`LEGACY_AUDIT_RULE_s077`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
