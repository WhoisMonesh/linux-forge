#!/usr/bin/env bash
mkdir -p /opt/tomcat-helpdesk/conf
cat <<'EOF' > /opt/tomcat-helpdesk/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc158) -->
<Context>
  <Resource LEGACY_DRIFT_TC158 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/helpdesk" />
</Context>
EOF
