Inspect `/etc/vault/policies/batch.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/batch/*` without deleting the rest of the file.
