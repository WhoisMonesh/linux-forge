```bash
grep -n 'LEGACY_AUDIT_RULE_s088' /etc/audit/rules.d/nginx.rules
sed -i 's|LEGACY_AUDIT_RULE_s088|-w /etc/nginx/ -p wa -k web|g' /etc/audit/rules.d/nginx.rules
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/audit/rules.d/nginx.rules` contained a drifted/misconfigured value (`LEGACY_AUDIT_RULE_s088`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
