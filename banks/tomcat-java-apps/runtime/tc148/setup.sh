#!/usr/bin/env bash
mkdir -p /opt/tomcat-files/conf
cat <<'EOF' > /opt/tomcat-files/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc148) -->
<Context>
  <Resource LEGACY_DRIFT_TC148 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/files" />
</Context>
EOF
