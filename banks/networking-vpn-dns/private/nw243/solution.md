```bash
grep -n 'LEGACY_DRIFT_NW243' /etc/nftables.d/gamma.nft
sed -i 's|LEGACY_DRIFT_NW243|table inet gamma_filter|g' /etc/nftables.d/gamma.nft
cat /etc/nftables.d/gamma.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/gamma.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW243`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
