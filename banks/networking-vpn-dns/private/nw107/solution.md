```bash
grep -n 'LEGACY_DRIFT_NW107' /etc/coredns/conf.d/meadow.corefile
sed -i 's|LEGACY_DRIFT_NW107|meadow.local:53|g' /etc/coredns/conf.d/meadow.corefile
cat /etc/coredns/conf.d/meadow.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/meadow.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW107`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
