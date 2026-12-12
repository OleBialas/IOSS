#!/usr/bin/env bash
# Starts the sandbox in a codespace. Runs at each start of the codespace.
# setup.py skips the seed steps when sandbox/.env exists.
set -euo pipefail

# The browser reaches Forgejo through the forwarded URL of port 3000.
# Forgejo itself keeps ROOT_URL http://localhost:3000/. See devcontainer.json.
browser_url="https://${CODESPACE_NAME}-3000.${GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN}/"

cd "$(dirname "$0")/../sandbox"

# The Docker daemon of the docker-in-docker feature can start after this script.
for _ in $(seq 30); do
  docker info >/dev/null 2>&1 && break
  sleep 2
done

docker compose up -d
python3 setup.py

# The browser shows the forwarded URL as the clone URL. That URL is private,
# so git cannot use it. Git sends requests for it to localhost instead.
git config --global url."http://localhost:3000/".insteadOf "${browser_url}"

# Show the login of the learner in the learner folder. Git ignores the file.
password=$(sed -n 's/^NEWCOMER_PASSWORD=//p' .env)
cat > ../learner/LOGIN.md <<EOF
# Sandbox login

- Forgejo in the browser: ${browser_url}tinystats/tinystats
- User: newcomer
- Password: ${password}

Clone the repository in the terminal. The clone URL that Forgejo shows works too:

\`\`\`bash
git clone http://localhost:3000/tinystats/tinystats.git
\`\`\`
EOF

echo
cat ../learner/LOGIN.md
