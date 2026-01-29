#!/usr/bin/env bash

if [ $# -eq 0 ]; then
    echo "Usage: $0 server_log"
    exit 1
fi

info_ct=$(grep -c "INFO" < $1)
warning_ct=$(grep -c "WARNING" < $1)
error_ct=$(grep -c "ERROR" < $1)
line_ct=$(wc -l < $1)

printf "\nLog Analysis Report\n===================\n"
printf "Total lines: %d\n" $line_ct
printf "INFO messages: %d\n" $info_ct 
printf "WARNING messages: %d\n" $warning_ct 
printf "ERROR messages: %d\n\n" $error_ct

recent_err=$(grep "ERROR" < $1 | tail -1)
printf "Most recent error:\n%s\n\n" "$recent_err"

unique_ct=$(grep -o '[[:alnum:]._%+-]\+@rice\.edu' $1 | sort | uniq | wc -l)
printf "Unique users logged in: %d\n" $unique_ct




