```bash
grep -n 'deprecated_net_rule' /etc/coredns/conf.d/lantern.corefile
sed -i 's|deprecated_net_rule|lantern.local:53|g' /etc/coredns/conf.d/lantern.corefile
cat /etc/coredns/conf.d/lantern.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/lantern.corefile` contained a drifted/misconfigured value (`deprecated_net_rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
