#!/bin/bash
find $1 -name '*.log' 2>/dev/null |xargs -I {} mv {} {}.old
