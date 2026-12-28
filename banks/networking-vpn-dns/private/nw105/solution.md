```bash
grep -n 'LEGACY_DRIFT_NW105' /etc/coredns/conf.d/lunar.corefile
sed -i 's|LEGACY_DRIFT_NW105|lunar.local:53|g' /etc/coredns/conf.d/lunar.corefile
cat /etc/coredns/conf.d/lunar.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/lunar.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW105`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
