#!/usr/bin/env bash
mkdir -p /opt/tomcat-kiosk/conf
cat <<'EOF' > /opt/tomcat-kiosk/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc166) -->
<Context>
  <Resource LEGACY_DRIFT_TC166 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/kiosk" />
</Context>
EOF
