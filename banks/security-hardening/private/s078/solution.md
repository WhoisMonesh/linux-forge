```bash
grep -n 'LEGACY_AUDIT_RULE_s078' /etc/audit/rules.d/group.rules
sed -i 's|LEGACY_AUDIT_RULE_s078|-w /etc/group -p wa -k group|g' /etc/audit/rules.d/group.rules
cat /etc/audit/rules.d/group.rules
```

**Root cause & fix:** The pre-staged file `/etc/audit/rules.d/group.rules` contained a drifted/misconfigured value (`LEGACY_AUDIT_RULE_s078`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
