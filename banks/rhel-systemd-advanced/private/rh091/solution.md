```bash
grep -n 'LEGACY_DRIFT_RH091' /etc/systemd/system/watch-dns.path
sed -i 's|LEGACY_DRIFT_RH091|PathChanged=/opt/watch/dns|g' /etc/systemd/system/watch-dns.path
cat /etc/systemd/system/watch-dns.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-dns.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH091`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
