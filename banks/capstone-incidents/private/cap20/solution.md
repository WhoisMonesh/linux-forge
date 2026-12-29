```bash
chmod +x /opt/ci/hooks/pre-deploy.sh
sed -i 's|concurrent = 1|concurrent = 8|g' /opt/ci/runner.ini
sed -i 's|environment = sandbox|environment = production|g' /opt/ci/runner.ini
cat /opt/ci/runner.ini
```

**Root cause & fix:** A non-executable hook blocked pipeline runs while runner concurrency (`1`) and environment (`sandbox`) drifted from production settings.
