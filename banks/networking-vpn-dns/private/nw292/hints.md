Inspect `/etc/nftables.d/nimbus.nft` first to locate the drifted setting. Update the line so it enforces `table inet nimbus_filter` without deleting the rest of the file.
