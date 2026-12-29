```bash
grep -n 'deprecated_net_rule' /etc/coredns/conf.d/kernel.corefile
sed -i 's|deprecated_net_rule|kernel.local:53|g' /etc/coredns/conf.d/kernel.corefile
cat /etc/coredns/conf.d/kernel.corefile
```

**Root cause & fix:** The pre-staged file `/etc/coredns/conf.d/kernel.corefile` contained a drifted/misconfigured value (`deprecated_net_rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
