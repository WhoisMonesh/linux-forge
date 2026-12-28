#!/usr/bin/env bash
mkdir -p /opt/tomcat-accounts/conf
cat <<'EOF' > /opt/tomcat-accounts/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc121) -->
<Context>
  <Resource LEGACY_DRIFT_TC121 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/accounts" />
</Context>
EOF
