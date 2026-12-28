#!/usr/bin/env bash
mkdir -p /opt/tomcat-links/conf
cat <<'EOF' > /opt/tomcat-links/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc169) -->
<Context>
  <Resource LEGACY_DRIFT_TC169 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/links" />
</Context>
EOF
