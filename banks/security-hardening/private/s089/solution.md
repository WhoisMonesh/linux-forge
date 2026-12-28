```bash
grep -n 'LEGACY_AUDIT_RULE_s089' /etc/audit/rules.d/systemd.rules
sed -i 's|LEGACY_AUDIT_RULE_s089|-w /etc/systemd/system/ -p wa -k units|g' /etc/audit/rules.d/systemd.rules
cat /etc/audit/rules.d/systemd.rules
```

**Root cause & fix:** The pre-staged file `/etc/audit/rules.d/systemd.rules` contained a drifted/misconfigured value (`LEGACY_AUDIT_RULE_s089`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
