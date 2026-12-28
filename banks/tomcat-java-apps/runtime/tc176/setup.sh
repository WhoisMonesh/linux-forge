#!/usr/bin/env bash
mkdir -p /opt/tomcat-mobile/conf
cat <<'EOF' > /opt/tomcat-mobile/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc176) -->
<Context>
  <Resource LEGACY_DRIFT_TC176 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/mobile" />
</Context>
EOF
