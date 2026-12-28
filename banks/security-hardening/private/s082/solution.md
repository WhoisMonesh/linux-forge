```bash
grep -n 'LEGACY_AUDIT_RULE_s082' /etc/audit/rules.d/cron.rules
sed -i 's|LEGACY_AUDIT_RULE_s082|-w /etc/crontab -p wa -k cron|g' /etc/audit/rules.d/cron.rules
cat /etc/audit/rules.d/cron.rules
```

**Root cause & fix:** The pre-staged file `/etc/audit/rules.d/cron.rules` contained a drifted/misconfigured value (`LEGACY_AUDIT_RULE_s082`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
