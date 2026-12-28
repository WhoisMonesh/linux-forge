Inspect `/etc/nftables.d/beacon.nft` first to locate the drifted setting. Update the line so it enforces `table inet beacon_filter` without deleting the rest of the file.
