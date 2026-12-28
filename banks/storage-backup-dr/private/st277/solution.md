```bash
grep -n 'LEGACY_DRIFT_ST277' /usr/local/bin/restic-dns.sh
sed -i 's|LEGACY_DRIFT_ST277|restic backup /srv/dns|g' /usr/local/bin/restic-dns.sh
chmod +x /usr/local/bin/restic-dns.sh
ls -l /usr/local/bin/restic-dns.sh && head -n 25 /usr/local/bin/restic-dns.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-dns.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST277`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
