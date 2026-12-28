```bash
grep -n 'LEGACY_DRIFT_NW086' /etc/coredns/conf.d/fiber.corefile
sed -i 's|LEGACY_DRIFT_NW086|fiber.local:53|g' /etc/coredns/conf.d/fiber.corefile
cat /etc/coredns/conf.d/fiber.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/fiber.corefile` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW086`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
