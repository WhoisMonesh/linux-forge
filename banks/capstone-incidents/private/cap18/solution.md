```bash
sed -i 's|PLAINTEXT://localhost:9092|PLAINTEXT://kafka.corp.internal:9092|g' /opt/kafka/config/server.properties
sed -i 's|log.retention.hours=1|log.retention.hours=168|g' /opt/kafka/config/server.properties
cat /opt/kafka/config/server.properties
```

**Root cause & fix:** Advertising `localhost` broke remote producer routing, and `1` hour retention discarded unconsumed messages.
