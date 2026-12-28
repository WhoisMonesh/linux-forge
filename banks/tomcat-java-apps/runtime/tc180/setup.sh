#!/usr/bin/env bash
mkdir -p /opt/tomcat-partner/conf
cat <<'EOF' > /opt/tomcat-partner/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc180) -->
<Context>
  <Resource LEGACY_DRIFT_TC180 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/partner" />
</Context>
EOF
