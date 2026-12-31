#!/bin/bash
mkdir -p "$1"
chown -R  root:"$2" "$1"
chmod g+ws "$1"
chmod +t "$1"
