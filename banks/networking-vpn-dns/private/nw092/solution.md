```bash
grep -n 'LEGACY_DRIFT_NW092' /etc/coredns/conf.d/granite.corefile
sed -i 's|LEGACY_DRIFT_NW092|granite.local:53|g' /etc/coredns/conf.d/granite.corefile
cat /etc/coredns/conf.d/granite.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/granite.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW092`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
