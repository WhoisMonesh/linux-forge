```bash
grep -n 'LEGACY_DRIFT_NW246' /etc/nftables.d/zeta.nft
sed -i 's|LEGACY_DRIFT_NW246|table inet zeta_filter|g' /etc/nftables.d/zeta.nft
cat /etc/nftables.d/zeta.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/zeta.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW246`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
