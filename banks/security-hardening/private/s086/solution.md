```bash
grep -n 'LEGACY_AUDIT_RULE_s086' /etc/audit/rules.d/selinux.rules
sed -i 's|LEGACY_AUDIT_RULE_s086|-w /etc/selinux/ -p wa -k mac|g' /etc/audit/rules.d/selinux.rules
cat /etc/audit/rules.d/selinux.rules
```

**Root cause & fix:** The pre-staged file `/etc/audit/rules.d/selinux.rules` contained a drifted/misconfigured value (`LEGACY_AUDIT_RULE_s086`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
