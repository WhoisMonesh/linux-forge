#!/usr/bin/env bash
mkdir -p /opt/tomcat-notify/conf
cat <<'EOF' > /opt/tomcat-notify/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc177) -->
<Context>
  <Resource LEGACY_DRIFT_TC177 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/notify" />
</Context>
EOF
