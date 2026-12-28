#!/usr/bin/env bash
mkdir -p /opt/tomcat-events/conf
cat <<'EOF' > /opt/tomcat-events/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc145) -->
<Context>
  <Resource LEGACY_DRIFT_TC145 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/events" />
</Context>
EOF
