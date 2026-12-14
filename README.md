# Network Health Checker

A small bash script that checks whether my Kali Linux VM has internet
access and tells me where the problem is if it doesn't.

## What it does
- Shows the date and my IPv4 address
- Pings 8.8.8.8 to test the internet connection
- Pings google.com to test DNS
- Prints one result: Internet OK, DNS problem, or Network down

## How to run
chmod +x netcheck.sh
./netcheck.sh

## Testing
I tested all 3 outcomes:
- Internet OK: normal connection
- Network down: disconnected the network adapter in VirtualBox
- DNS problem: replaced google.com with a fake name that cannot exist

## What I learned
- If pinging 8.8.8.8 works but google.com fails, the problem is DNS,
  not the internet
- I used if/else so the script can choose a message based on the ping results
- chmod +x adds the executable permission, so I can run my script like a program 
- hostname -I printed both my IPv4 and IPv6 addresses, so I changed
  echo "My IP: $(hostname -I)" to
  echo "My IP: $(hostname -I | awk '{print $1}')"
  awk '{print $1}' keeps only the first item, which is my IPv4 address.
- I tested all 3 outcomes (Internet OK, Network down, DNS problem)
  to make sure each branch of the script works.

## Tools used
Kali Linux (VirtualBox), bash, ping
