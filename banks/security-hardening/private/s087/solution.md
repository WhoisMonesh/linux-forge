```bash
grep -n 'LEGACY_AUDIT_RULE_s087' /etc/audit/rules.d/apparmor.rules
sed -i 's|LEGACY_AUDIT_RULE_s087|-w /etc/apparmor.d/ -p wa -k mac|g' /etc/audit/rules.d/apparmor.rules
cat /etc/audit/rules.d/apparmor.rules
```

**Root cause & fix:** The pre-staged file `/etc/audit/rules.d/apparmor.rules` contained a drifted/misconfigured value (`LEGACY_AUDIT_RULE_s087`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
