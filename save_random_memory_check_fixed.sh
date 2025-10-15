#!/bin/bash

# Create a random filename for the memory check script
random_name="memory_check_$(date +%s%N).sh"

# Save the memory check script to the randomly named file
cat > "$random_name" << 'EOF'
#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Information:"
echo "========================="
free -h

echo ""
echo "Detailed Memory Information:"
echo "============================"
cat /proc/meminfo

echo ""
echo "Memory Usage Percentage:"
echo "========================"
# Calculate and display memory usage percentage
total_mem=$(free | grep Mem | awk '{print $2}')
used_mem=$(free | grep Mem | awk '{print $3}')
mem_percentage=$(awk "BEGIN {printf \"%.2f\", $used_mem*100/$total_mem}")
echo "Memory Usage: $mem_percentage%"

echo ""
echo "Swap Information:"
echo "================="
swapon --show

echo ""
echo "Memory check completed at: $(date)"
EOF

echo "Memory check script saved to: $random_name"
chmod +x "$random_name"