```bash
grep -n 'LEGACY_DRIFT_ED167' /etc/squid/conf.d/git.conf
sed -i 's|LEGACY_DRIFT_ED167|allow_git|g' /etc/squid/conf.d/git.conf
cat /etc/squid/conf.d/git.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/git.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED167`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
