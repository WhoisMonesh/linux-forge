```bash
grep -n 'LEGACY_DRIFT_NW067' /etc/coredns/conf.d/theta.corefile
sed -i 's|LEGACY_DRIFT_NW067|theta.local:53|g' /etc/coredns/conf.d/theta.corefile
cat /etc/coredns/conf.d/theta.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/theta.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW067`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
