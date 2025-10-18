#!/bin/bash

# Generate a random filename for the memory checking script
random_name="memory_check_$(date +%s%N | cut -c1-10).sh"

# Content for the memory checking script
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
echo "Memory Usage by Processes (top 10):"
echo "=================================="
ps aux --sort=-%mem | head -11
EOF

# Make the generated script executable
chmod +x "$random_name"

echo "Memory checking script created: $random_name"
echo "To run it, execute: ./$random_name"