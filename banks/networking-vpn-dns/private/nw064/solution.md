```bash
grep -n 'LEGACY_DRIFT_NW064' /etc/coredns/conf.d/delta.corefile
sed -i 's|LEGACY_DRIFT_NW064|delta.local:53|g' /etc/coredns/conf.d/delta.corefile
cat /etc/coredns/conf.d/delta.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/delta.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW064`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
