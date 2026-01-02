
#!/bin/bash

use=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

if [ "$use" -ge 6 ]
then
  echo "disk usage is high: $use%"
else
  echo "disk usage is good: $use%"
fi
