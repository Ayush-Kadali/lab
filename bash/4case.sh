#!/bin/bash

var="THS IS INSANE"

echo "$var" | tr '[A-Z]' '[a-z]'

echo "For converting only first character"

var="this is insane"

var2=$(echo "$var" | awk '{print toupper(substr($0,1,1)) substr($0,2)}')
echo "First char uppercase: $var2"
