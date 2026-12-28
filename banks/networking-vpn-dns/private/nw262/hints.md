Inspect `/etc/nftables.d/echo.nft` first to locate the drifted setting. Update the line so it enforces `table inet echo_filter` without deleting the rest of the file.
