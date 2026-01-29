#!/usr/bin/env bash

if [ $# -eq 0 ]; then
    echo "Usage: $0 script_to_run"
    exit 1
fi

stdout_file=$(mktemp)
stderr_file=$(mktemp)

i=1

start_time=$(date +%s.%N)

while true; do
    "./$1" 1> "$stdout_file" 2> "$stderr_file"
    
    exit_status=$?

    if [ $exit_status -eq 0 ]; then
         printf "Run %d: success\n" $i         
    else 
	 printf "Run %d: FAILED\n" $i
	 break
    fi
    ((i++))
done

end_time=$(date +%s.%N)
duration=$(echo "$end_time - $start_time" | bc)

output_stdout=$(cat "$stdout_file")
output_stderr=$(cat "$stderr_file")

rm "$stdout_file" "$stderr_file"

printf "\nStatistics:\n"
printf " - Successful runs: %d\n" $((i - 1))
printf " - Failed on run: %d\n" $i
printf " - Total time: %f seconds\n" $duration

printf "\nError output:\n%s\n" "$output_stderr" 
printf "\nStandard output from failed run:\n%s\n" "$output_stdout"




