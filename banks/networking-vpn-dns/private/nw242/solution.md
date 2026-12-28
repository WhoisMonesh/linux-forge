```bash
grep -n 'LEGACY_DRIFT_NW242' /etc/nftables.d/beta.nft
sed -i 's|LEGACY_DRIFT_NW242|table inet beta_filter|g' /etc/nftables.d/beta.nft
cat /etc/nftables.d/beta.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/beta.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW242`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
