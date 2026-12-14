#!/usr/bin/bash
set -x
cat /run/secrets/id_rsa.pub >> /home/cm/.ssh/authorized_keys
chown cm /home/cm/.ssh/authorized_keys
cat /run/secrets/id_rsa.pub >> /home/ubuntu/.ssh/authorized_keys
chown ubuntu /home/ubuntu/.ssh/authorized_keys
. /etc/os-release
# Register the os_type/os_version that teuthology jobs will ask for.
case "$ID" in
    centos)
        # CentOS Stream: VERSION_ID is the major version, e.g. "9" -> "9.stream"
        VERSION_ID="${VERSION_ID}.stream"
        ;;
    rocky|almalinux)
        # VERSION_ID is e.g. "10.3"; jobs request the major version ("10"),
        # which teuthology treats as the latest minor release.
        VERSION_ID="${VERSION_ID%%.*}"
        # teuthology calls AlmaLinux "alma" (see orchestra/opsys.py)
        if [ "$ID" = 'almalinux' ]; then
            ID=alma
        fi
        ;;
esac
payload="{\"name\": \"$(hostname)\", \"machine_type\": \"testnode\", \"up\": true, \"locked\": false, \"os_type\": \"${ID}\", \"os_version\": \"${VERSION_ID}\"}"
for i in $(seq 1 5); do
    echo "attempt $i"
    curl -v -f -d "$payload" http://paddles:8080/nodes/ && break
    sleep 1
done
mkdir -p /run/sshd
exec /usr/lib/systemd/systemd --system
