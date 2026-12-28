Inspect `/etc/nftables.d/lattice.nft` first to locate the drifted setting. Update the line so it enforces `table inet lattice_filter` without deleting the rest of the file.
