# ESP8266 Web Text Sender

This project allows you to send text from a web browser to an ESP8266 microcontroller, which will then print the text to the serial monitor.

## How it Works

The project consists of two parts:

1.  A Python Flask web application that provides a simple web page with a text input field and a "Send" button.
2.  An Arduino sketch for the ESP8266 that connects to your Wi-Fi network, retrieves the text from the Flask application, and prints it to the serial monitor.

## Requirements

### Flask Web Application

*   Python 3
*   Flask

### ESP8266

*   An ESP8266-based microcontroller (e.g., NodeMCU, Wemos D1 Mini)
*   Arduino IDE with ESP8266 board support
*   Micro USB cable

## Setup

### 1. Flask Web Application

1.  **Install Flask:**
    ```bash
    pip install Flask
    ```

2.  **Find your server's IP address:**
    *   **Linux/macOS:** Open a terminal and run `ifconfig` or `ip a`.
    *   **Windows:** Open Command Prompt and run `ipconfig`.
    Look for the "inet" or "IPv4 Address" of your local network interface (e.g., `eth0`, `wlan0`, `Wi-Fi`). It will likely be something like `192.168.1.x`.

3.  **Run the Flask application:**
    ```bash
    python app.py
    ```
    The application will start on `http://0.0.0.0:5000`. You can access it from other devices on the same network using `http://<your_server_ip>:5000`.

### 2. ESP8266

1.  **Set up the Arduino IDE for ESP8266:**
    *   If you haven't already, download and install the [Arduino IDE](https://www.arduino.cc/en/software).
    *   Go to **File > Preferences**.
    *   In the "Additional Boards Manager URLs" field, add the following URL:
        ```
        http://arduino.esp8266.com/stable/package_esp8266com_index.json
        ```
    *   Go to **Tools > Board > Boards Manager...**.
    *   Search for "esp8266" and install the "esp8266 by ESP8266 Community" package.
    *   Select your ESP8266 board from the **Tools > Board** menu (e.g., "NodeMCU 1.0 (ESP-12E Module)").

2.  **Configure the code:**
    *   Open the `esp8266_code.ino` file in the Arduino IDE.
    *   Update the following lines with your Wi-Fi credentials and the IP address of the computer running the Flask app:
        ```cpp
        const char* ssid = "YOUR_WIFI_SSID";
        const char* password = "YOUR_WIFI_PASSWORD";
        const char* server_ip = "YOUR_SERVER_IP"; // e.g., "192.168.1.5"
        ```

3.  **Upload the code:**
    *   Connect your ESP8266 to your computer via USB.
    *   Select the correct COM port under **Tools > Port**.
    *   Click the "Upload" button (the arrow icon).

## Usage

1.  Make sure the Flask application is running.
2.  Power on your ESP8266 (it will automatically connect to Wi-Fi and start fetching data).
3.  Open the Arduino IDE and go to **Tools > Serial Monitor**. Set the baud rate to **115200**. You should see it trying to connect and then printing any text it receives.
4.  Open a web browser on any device on the same network and navigate to `http://<your_server_ip>:5000`.
5.  Enter some text in the input field and click "Send".
6.  The text you entered will appear in the Arduino Serial Monitor.
