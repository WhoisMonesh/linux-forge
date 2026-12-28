```bash
grep -n 'LEGACY_AUDIT_RULE_s076' /etc/audit/rules.d/identity.rules
sed -i 's|LEGACY_AUDIT_RULE_s076|-w /etc/passwd -p wa -k identity|g' /etc/audit/rules.d/identity.rules
cat /etc/audit/rules.d/identity.rules
```

**Root cause & fix:** The pre-staged file `/etc/audit/rules.d/identity.rules` contained a drifted/misconfigured value (`LEGACY_AUDIT_RULE_s076`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
