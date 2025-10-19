#!/bin/bash

# Exit on error
set -e

# 1. Install dependencies
echo "Installing dependencies..."
sudo apt-get update
sudo apt-get install -y python3-tk xvfb fluxbox novnc x11vnc imagemagick

# 2. Configure and start virtual display and window manager
echo "Starting virtual display and window manager..."
Xvfb :1 -screen 0 1280x720x24 &
export DISPLAY=:1
fluxbox &

# 3. Start VNC server
echo "Starting VNC server..."
x11vnc -display :1 -nopw -forever &

# 4. Start noVNC
echo "Starting noVNC..."
/usr/share/novnc/utils/novnc_proxy --listen 6080 --vnc localhost:5900 &

# 5. Create a sample Tkinter application
echo "Creating Tkinter application..."
cat > tkinter_app.py <<EOL
import tkinter as tk

root = tk.Tk()
root.title("Tkinter on noVNC")
root.geometry("300x200")

label = tk.Label(root, text="Hello, World!")
label.pack(pady=20)

root.mainloop()
EOL

# 6. Run the Tkinter application
echo "Running Tkinter application..."
python3 tkinter_app.py &

echo "Setup complete. Access the Tkinter application via a web browser at http://localhost:6080/vnc.html"

# Keep the script running to keep the processes alive
wait
