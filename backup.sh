#!/bin/bash
umask 077
mkdir -p /var/backups/server
tar -czf /var/backups/server/backup-$(date +%F).tar.gz /etc /var/www
find /var/backups/server -name 'backup-*.tar.gz' -mtime +6 -delete
