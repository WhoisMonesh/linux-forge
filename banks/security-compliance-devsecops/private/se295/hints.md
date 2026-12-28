Inspect `/etc/vault/policies/ha.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/ha/*` without deleting the rest of the file.
