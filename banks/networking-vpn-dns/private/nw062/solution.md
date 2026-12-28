```bash
grep -n 'LEGACY_DRIFT_NW062' /etc/coredns/conf.d/beta.corefile
sed -i 's|LEGACY_DRIFT_NW062|beta.local:53|g' /etc/coredns/conf.d/beta.corefile
cat /etc/coredns/conf.d/beta.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/beta.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW062`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
