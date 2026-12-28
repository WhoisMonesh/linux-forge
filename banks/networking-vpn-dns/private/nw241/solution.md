```bash
grep -n 'LEGACY_DRIFT_NW241' /etc/nftables.d/alpha.nft
sed -i 's|LEGACY_DRIFT_NW241|table inet alpha_filter|g' /etc/nftables.d/alpha.nft
cat /etc/nftables.d/alpha.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/alpha.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW241`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
