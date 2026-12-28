```bash
grep -n 'LEGACY_AUDIT_RULE_s084' /etc/audit/rules.d/sysctl.rules
sed -i 's|LEGACY_AUDIT_RULE_s084|-w /etc/sysctl.conf -p wa -k sysctl|g' /etc/audit/rules.d/sysctl.rules
cat /etc/audit/rules.d/sysctl.rules
```

**Root cause & fix:** The pre-staged file `/etc/audit/rules.d/sysctl.rules` contained a drifted/misconfigured value (`LEGACY_AUDIT_RULE_s084`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
