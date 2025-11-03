#!/bin/bash

# Generate a random filename with .sh extension
random_name="memory_check_$(openssl rand -hex 6).sh"

# Create the script with memory check functionality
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
EOF

# Make the script executable
chmod +x "$random_name"

echo "Memory check script created with random name: $random_name"