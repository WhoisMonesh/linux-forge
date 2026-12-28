```bash
grep -n 'LEGACY_DRIFT_NW272' /etc/nftables.d/granite.nft
sed -i 's|LEGACY_DRIFT_NW272|table inet granite_filter|g' /etc/nftables.d/granite.nft
cat /etc/nftables.d/granite.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/granite.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW272`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
