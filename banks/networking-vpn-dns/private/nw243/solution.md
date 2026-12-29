```bash
grep -n 'table inet old_filter' /etc/nftables.d/gamma.nft
sed -i 's|table inet old_filter|table inet gamma_filter|g' /etc/nftables.d/gamma.nft
cat /etc/nftables.d/gamma.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/gamma.nft` contained a drifted/misconfigured value (`table inet old_filter`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
