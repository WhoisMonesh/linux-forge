```bash
grep -n 'LEGACY_AUDIT_RULE_s079' /etc/audit/rules.d/sudoers.rules
sed -i 's|LEGACY_AUDIT_RULE_s079|-w /etc/sudoers -p wa -k scope|g' /etc/audit/rules.d/sudoers.rules
cat /etc/audit/rules.d/sudoers.rules
```

**Root cause & fix:** The pre-staged file `/etc/audit/rules.d/sudoers.rules` contained a drifted/misconfigured value (`LEGACY_AUDIT_RULE_s079`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
