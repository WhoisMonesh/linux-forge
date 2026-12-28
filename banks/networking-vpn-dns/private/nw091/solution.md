```bash
grep -n 'LEGACY_DRIFT_NW091' /etc/coredns/conf.d/glide.corefile
sed -i 's|LEGACY_DRIFT_NW091|glide.local:53|g' /etc/coredns/conf.d/glide.corefile
cat /etc/coredns/conf.d/glide.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/glide.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW091`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
