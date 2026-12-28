```bash
grep -n 'LEGACY_DRIFT_D011' /usr/local/bin/dns-probe.sh
sed -i 's|LEGACY_DRIFT_D011|dig +short|g' /usr/local/bin/dns-probe.sh
chmod +x /usr/local/bin/dns-probe.sh
ls -l /usr/local/bin/dns-probe.sh && head -n 25 /usr/local/bin/dns-probe.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/dns-probe.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_D011`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
