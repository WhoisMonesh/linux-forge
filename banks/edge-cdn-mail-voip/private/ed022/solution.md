```bash
grep -n 'LEGACY_DRIFT_ED022' /etc/postfix/maps/cli.cf
sed -i 's|LEGACY_DRIFT_ED022|cli.corp.internal|g' /etc/postfix/maps/cli.cf
cat /etc/postfix/maps/cli.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/cli.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED022`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
