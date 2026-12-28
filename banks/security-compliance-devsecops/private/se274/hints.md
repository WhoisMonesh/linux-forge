Inspect `/etc/vault/policies/cron.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/cron/*` without deleting the rest of the file.
