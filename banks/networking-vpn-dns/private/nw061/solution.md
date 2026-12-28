```bash
grep -n 'LEGACY_DRIFT_NW061' /etc/coredns/conf.d/alpha.corefile
sed -i 's|LEGACY_DRIFT_NW061|alpha.local:53|g' /etc/coredns/conf.d/alpha.corefile
cat /etc/coredns/conf.d/alpha.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/alpha.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW061`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
