#!/usr/bin/env bash
mkdir -p /opt/tomcat-jobs/conf
cat <<'EOF' > /opt/tomcat-jobs/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc165) -->
<Context>
  <Resource LEGACY_DRIFT_TC165 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/jobs" />
</Context>
EOF
