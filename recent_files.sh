#!/usr/bin/env bash

find . -type f -not -path '*/.*' -exec ls -lht {} \; | sort | head -n 10




