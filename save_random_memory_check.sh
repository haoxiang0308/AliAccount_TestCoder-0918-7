#!/bin/bash

# Generate a random name for the memory check script
random_name="memory_check_$(date +%s%N).sh"

# Save the memory usage check script to the randomly named file
cat > "$random_name" << 'EOF'
#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Information:"
echo "========================="
free -h
echo ""
echo "Detailed Memory Information:"
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"
echo ""
echo "Memory Usage Percentage:"
df -h | grep -E "^/dev/" | awk '{print $5 " used on " $1}'
EOF

echo "Memory check script saved to: $random_name"
chmod +x "$random_name"