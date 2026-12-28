```bash
grep -n 'LEGACY_DRIFT_RH153' /etc/systemd/system/app-dns.slice
sed -i 's|LEGACY_DRIFT_RH153|Description=Slice dns|g' /etc/systemd/system/app-dns.slice
cat /etc/systemd/system/app-dns.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-dns.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH153`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
