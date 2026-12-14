
#!/bin/bash
# Network Health Checker

echo "Checking network..."
echo "Date: $(date)"
echo "My IP: $(hostname -I | awk '{print $1}')"

if ping -c 2 -W 2 8.8.8.8 > /dev/null 2>&1; then
    IP_OK="yes"
else
    IP_OK="no"
fi

if ping -c 2 -W 2 google.com > /dev/null 2>&1; then
    NAME_OK="yes"
else
    NAME_OK="no"
fi

if [ "$IP_OK" = "yes" ] && [ "$NAME_OK" = "yes" ]; then
    echo "Internet OK"
elif [ "$IP_OK" = "yes" ]; then
    echo "DNS problem"
else
    echo "Network down"
fi
