#!/usr/bin/env bash
set -euo pipefail

home=/home/vagrant
ssh_dir="$home/.ssh"
install -d -m 700 -o vagrant -g vagrant "$ssh_dir"

case "${1:-}" in
  server)
    key=$(cat "$home/lesson6-key.pub")
    auth="$ssh_dir/authorized_keys"

    touch "$auth"
    if ! grep -Fqx -- "$key" "$auth"; then
      printf '\n%s\n' "$key" >> "$auth"
    fi

    chown vagrant:vagrant "$auth"
    chmod 600 "$auth"
    rm -f "$home/lesson6-key.pub"
    ;;

  client)
    install -m 600 -o vagrant -g vagrant \
      "$home/lesson6-key" "$ssh_dir/lesson6_ed25519"
    rm -f "$home/lesson6-key"

    cat > "$ssh_dir/config" <<EOF
Host server
    HostName ${2:?Server IP is required}
    User vagrant
    IdentitiesOnly yes
EOF
    chown vagrant:vagrant "$ssh_dir/config"
    chmod 600 "$ssh_dir/config"
    ;;

  *)
    echo "Usage: $0 server | client SERVER_IP" >&2
    exit 1
    ;;
esac