Inspect `/etc/vault/policies/job.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/job/*` without deleting the rest of the file.
