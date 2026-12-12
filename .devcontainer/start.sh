#!/usr/bin/env bash
# Starts the sandbox in a codespace. Runs at each start of the codespace.
# setup.py skips the seed steps when sandbox/.env exists.
set -euo pipefail

# The browser reaches Forgejo through the forwarded URL of port 3000.
# Forgejo builds its links from ROOT_URL, so ROOT_URL is this URL.
# compose.yaml reads FORGEJO_ROOT_URL. setup.py gives it to the runner.
browser_url="https://${CODESPACE_NAME}-3000.${GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN}/"
export FORGEJO_ROOT_URL="${browser_url}"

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

# Show the logins of the learner in the learner folder. Git ignores the file.
# The file shows no clone URL: the learner copies it from Forgejo.
contributor_password=$(sed -n 's/^CONTRIBUTOR_PASSWORD=//p' .env)
newcomer_password=$(sed -n 's/^NEWCOMER_PASSWORD=//p' .env)
cat > ../learner/LOGIN.md <<EOF
# Sandbox login

Forgejo in the browser: ${browser_url}tinystats/tinystats

| Role | User | Password | Access |
| :-- | :-- | :-- | :-- |
| Contributor | contributor | ${contributor_password} | Write. Clone the repository. |
| Newcomer | newcomer | ${newcomer_password} | Read only. Fork the repository first. |
EOF

# The learner works in the tinystats clone, outside the learner folder.
# Each new terminal shows the login. Add the line only once.
login_file="$(cd ../learner && pwd)/LOGIN.md"
grep -qF "${login_file}" ~/.bashrc || echo "cat '${login_file}'" >> ~/.bashrc

echo
cat ../learner/LOGIN.md
