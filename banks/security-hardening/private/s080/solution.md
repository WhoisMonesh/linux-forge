```bash
grep -n 'LEGACY_AUDIT_RULE_s080' /etc/audit/rules.d/sudoers-d.rules
sed -i 's|LEGACY_AUDIT_RULE_s080|-w /etc/sudoers.d/ -p wa -k scope|g' /etc/audit/rules.d/sudoers-d.rules
cat /etc/audit/rules.d/sudoers-d.rules
```

**Root cause & fix:** The pre-staged file `/etc/audit/rules.d/sudoers-d.rules` contained a drifted/misconfigured value (`LEGACY_AUDIT_RULE_s080`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
