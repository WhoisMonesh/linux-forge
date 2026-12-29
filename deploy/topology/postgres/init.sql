CREATE TABLE IF NOT EXISTS health_checks (
    id SERIAL PRIMARY KEY,
    node_name TEXT NOT NULL,
    status TEXT NOT NULL,
    checked_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

INSERT INTO health_checks (node_name, status) VALUES
    ('lb-01', 'healthy'),
    ('web-01', 'healthy'),
    ('db-01', 'healthy');
