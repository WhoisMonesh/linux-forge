#!/usr/bin/env bash
mkdir -p /opt/tomcat-flags/conf
cat <<'EOF' > /opt/tomcat-flags/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc150) -->
<Context>
  <Resource LEGACY_DRIFT_TC150 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/flags" />
</Context>
EOF
