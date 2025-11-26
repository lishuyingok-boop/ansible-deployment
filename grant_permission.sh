# Grant execute permission to all .sh files in the current directory and subdirectories
find . -type f -name "*.sh" -exec chmod +x {} \;
