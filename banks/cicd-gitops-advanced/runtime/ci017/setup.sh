#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/cobalt
cat <<'EOF' > /opt/gitops/gitlab/cobalt/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-cobal | cicd-gitops-advanced/ci017)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing cobalt
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
