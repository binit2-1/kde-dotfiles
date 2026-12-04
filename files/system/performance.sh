#!/usr/bin/env bash
# Optional system tuning for a 16 GB laptop. Run with: sudo bash files/system/performance.sh
# - zram: as big as RAM, zstd compression (more usable memory)
# - swappiness etc. tuned for zram
# - systemd-oomd: kill the worst app under memory pressure instead of freezing
# - stop services that don't need to run at every boot (still startable by hand)
# - trim journal, coredumps and dnf cache
# Safe to run twice. Old files are copied to /root/performance-backup-<date>/.
# Undo: restore from that folder, `systemctl disable --now systemd-oomd`,
#       `systemctl enable mysqld ollama abrtd ModemManager`.
set -euo pipefail
[ "$(id -u)" -eq 0 ] || { echo "Run with sudo"; exit 1; }
B="/root/performance-backup-$(date +%Y%m%d-%H%M%S)"; mkdir -p "$B"
save() { [ -e "$1" ] && cp -a --parents "$1" "$B/" || true; }
say() { printf '\033[38;2;203;166;247m==>\033[0m %s\n' "$*"; }

say "zram: size = RAM, zstd"
save /etc/systemd/zram-generator.conf
cat > /etc/systemd/zram-generator.conf <<'EOF'
[zram0]
zram-size = ram
compression-algorithm = zstd
EOF

say "Kernel memory settings for zram"
save /etc/sysctl.d/99-zram.conf
cat > /etc/sysctl.d/99-zram.conf <<'EOF'
vm.swappiness = 180
vm.page-cluster = 0
vm.watermark_scale_factor = 125
EOF
sysctl -q --system

say "systemd-oomd on"
systemctl enable --now systemd-oomd

say "Stop boot-time services you don't need all the time"
for s in mysqld ollama abrtd abrt-journal-core abrt-oops abrt-xorg ModemManager; do
  if systemctl list-unit-files "$s.service" --no-legend | grep -q .; then
    systemctl disable --now "$s" >/dev/null 2>&1 && echo "  disabled $s" || echo "  skipped $s"
  fi
done

say "Journal: keep at most 200 MB"
mkdir -p /etc/systemd/journald.conf.d
printf '[Journal]\nSystemMaxUse=200M\n' > /etc/systemd/journald.conf.d/size.conf
systemctl restart systemd-journald
journalctl --vacuum-size=200M -q || true

say "Remove old crash dumps and dnf cache"
rm -f /var/lib/systemd/coredump/* || true
dnf clean all -q || true

say "Apply zram now if the swapped data fits in RAM, otherwise at next boot"
systemctl daemon-reload
used=$(awk '/SwapTotal/{t=$2} /SwapFree/{f=$2} END{print t-f}' /proc/meminfo)
avail=$(awk '/MemAvailable/{print $2}' /proc/meminfo)
if [ "$used" -lt $((avail - 2097152)) ]; then
  if systemctl stop dev-zram0.swap && systemctl restart systemd-zram-setup@zram0 && systemctl start dev-zram0.swap; then
    echo "  zram applied now"
  else
    echo "  could not switch zram now: it applies after reboot"
  fi
else
  echo "  not enough free RAM to move swap now: zram changes apply after reboot"
fi
zramctl; sysctl vm.swappiness; systemctl is-active systemd-oomd
say "Done. Backups in $B"
