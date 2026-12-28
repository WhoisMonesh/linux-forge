```bash
grep -n 'LEGACY_DRIFT_NW244' /etc/nftables.d/delta.nft
sed -i 's|LEGACY_DRIFT_NW244|table inet delta_filter|g' /etc/nftables.d/delta.nft
cat /etc/nftables.d/delta.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/delta.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW244`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
