```bash
groupadd dataeng
useradd -m -s /bin/bash -G dataeng rohan-etl
id rohan-etl
```

**Root cause & fix:** The required account/group state for `Provision ETL Pipeline Owner (rohan-etl)` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
