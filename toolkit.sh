#!/bin/bash

echo "===== Incident Response Toolkit ====="
echo "1. Running Processes"
echo "2. Open Ports"
echo "3. Disk Usage"
echo "4. Network Connections"
echo "5. Failed Login Attempts"
echo "6. Exit"

read -p "Enter choice: " choicedhivya30@

case $choice in
    1)
        ps aux > processes.txt
        echo "Data saved in processes.txt"
        ;;
    2)
        ss -tuln > ports.txt
        echo "Data saved in ports.txt"
        ;;
    3)
        df -h > disk_usage.txt
        echo "Data saved in disk_usage.txt"
        ;;
    4)
        ss -tun > network.txt
        echo "Data saved in network.txt"
        ;;
    5)
        grep "Failed" /var/log/auth.log > failed_logins.txt 2>/dev/null
        echo "Data saved in failed_logins.txt"
        ;;
    6)
        echo "Exiting..."
        ;;
    *)