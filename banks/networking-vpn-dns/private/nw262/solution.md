```bash
grep -n 'LEGACY_DRIFT_NW262' /etc/nftables.d/echo.nft
sed -i 's|LEGACY_DRIFT_NW262|table inet echo_filter|g' /etc/nftables.d/echo.nft
cat /etc/nftables.d/echo.nft
```

**Root cause & fix:** The pre-staged file `/etc/nftables.d/echo.nft` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW262`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
