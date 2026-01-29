#!/usr/bin/env bash

find . -name "*.html" -print0 | xargs -0 tar -cvzf html_backup_$(date +%Y-%m-%d).tar.gz



