```bash
grep -n 'LEGACY_DRIFT_NW271' /etc/nftables.d/glide.nft
sed -i 's|LEGACY_DRIFT_NW271|table inet glide_filter|g' /etc/nftables.d/glide.nft
cat /etc/nftables.d/glide.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/glide.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW271`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
