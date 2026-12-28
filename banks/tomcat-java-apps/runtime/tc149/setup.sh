#!/usr/bin/env bash
mkdir -p /opt/tomcat-finance/conf
cat <<'EOF' > /opt/tomcat-finance/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc149) -->
<Context>
  <Resource LEGACY_DRIFT_TC149 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/finance" />
</Context>
EOF
