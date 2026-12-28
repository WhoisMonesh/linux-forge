```bash
grep -n 'LEGACY_DRIFT_NW099' /etc/coredns/conf.d/kernel.corefile
sed -i 's|LEGACY_DRIFT_NW099|kernel.local:53|g' /etc/coredns/conf.d/kernel.corefile
cat /etc/coredns/conf.d/kernel.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/kernel.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW099`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
