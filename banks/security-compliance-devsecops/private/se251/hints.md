Inspect `/etc/vault/policies/alert.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/alert/*` without deleting the rest of the file.
