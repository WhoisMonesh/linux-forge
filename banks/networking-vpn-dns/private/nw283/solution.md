```bash
grep -n 'table inet old_filter' /etc/nftables.d/legacy.nft
sed -i 's|table inet old_filter|table inet legacy_filter|g' /etc/nftables.d/legacy.nft
cat /etc/nftables.d/legacy.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/legacy.nft` contained a drifted/misconfigured value (`table inet old_filter`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
