```bash
grep -n 'LEGACY_DRIFT_ED185' /etc/squid/conf.d/mesh.conf
sed -i 's|LEGACY_DRIFT_ED185|allow_mesh|g' /etc/squid/conf.d/mesh.conf
cat /etc/squid/conf.d/mesh.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/mesh.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED185`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
