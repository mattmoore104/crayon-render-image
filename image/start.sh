#!/bin/sh
# Lets in only the key the renter passes as PUBLIC_KEY. Host keys are made fresh on each machine.
set -eu
: "${PUBLIC_KEY:?PUBLIC_KEY is not set}"
umask 077
mkdir -p /root/.ssh /run/sshd
printf '%s\n' "$PUBLIC_KEY" > /root/.ssh/authorized_keys
ssh-keygen -A
chmod 755 /run/sshd
exec /usr/sbin/sshd -D -e -o PasswordAuthentication=no -o KbdInteractiveAuthentication=no -o PermitRootLogin=prohibit-password
