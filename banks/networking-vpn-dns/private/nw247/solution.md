```bash
grep -n 'LEGACY_DRIFT_NW247' /etc/nftables.d/theta.nft
sed -i 's|LEGACY_DRIFT_NW247|table inet theta_filter|g' /etc/nftables.d/theta.nft
cat /etc/nftables.d/theta.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/theta.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW247`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
