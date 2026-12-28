```bash
grep -n 'LEGACY_DRIFT_ED155' /etc/squid/conf.d/edge.conf
sed -i 's|LEGACY_DRIFT_ED155|allow_edge|g' /etc/squid/conf.d/edge.conf
cat /etc/squid/conf.d/edge.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/edge.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED155`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
