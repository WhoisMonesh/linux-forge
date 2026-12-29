```bash
grep -n 'table inet old_filter' /etc/nftables.d/orbit.nft
sed -i 's|table inet old_filter|table inet orbit_filter|g' /etc/nftables.d/orbit.nft
cat /etc/nftables.d/orbit.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/orbit.nft` contained a drifted/misconfigured value (`table inet old_filter`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
