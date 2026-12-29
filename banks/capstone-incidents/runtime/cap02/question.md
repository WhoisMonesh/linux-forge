# [SEV-1] Tomcat OOM Crash + Connector Port + Systemd Restart

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Primary Node `{{.node}}`

The payment Tomcat instance keeps crashing under peak load and fails to auto-recover.

**Scope & Acceptance Criteria:**
1. Raise max JVM heap in `/opt/tomcat/bin/setenv.sh` from `-Xmx128m` to `-Xmx2048m` and ensure it is executable.
2. Correct the HTTP Connector port in `/opt/tomcat/conf/server.xml` from `19999` to `8080`.
3. Set `Restart=always` inside `[Service]` of `/etc/systemd/system/tomcat-app.service`.
