#!/bin/bash

# Generate a random filename with .sh extension
random_filename=$(mktemp --suffix=.sh)

# Write the memory usage checking script to the random file
cat > "$random_filename" << 'EOF'
#!/bin/bash

echo "Memory Usage Information:"
echo "========================="

# Display memory usage in a human-readable format
echo "Memory usage summary:"
free -h

echo ""
echo "Detailed memory information:"
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"

echo ""
echo "Swap usage:"
swapon --show

echo ""
echo "Memory usage by processes (top 10 memory consuming processes):"
ps aux --sort=-%mem | head -11
EOF

# Make the random file executable
chmod +x "$random_filename"

echo "Memory checking script created at: $random_filename"
echo "To run it, execute: bash $random_filename"