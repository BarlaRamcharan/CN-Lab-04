# CN-Lab-04
# CN Lab 04 - TCP File Transfer

**Aim:** Develop a TCP-based client-server application to transfer files reliably between two systems.

## Files

- `TCP_Server_Program.py` - Server listens on port 5001 and saves files in `received_files/`
- `TCP_Client_Program.py` - Client sends a file to the server
- `sample.txt` - Sample file used for testing
- `screenshots/` - Output screenshots

## How to Run

1. Start the server: `python TCP_Server_Program.py`
2. In a second terminal, start the client: `python TCP_Client_Program.py`
3. Enter the full file path, for example `C:\Users\chara\OneDrive\Desktop\CN LAB\sample.txt`

## Output

### Server Window

![Server Window](screenshots/exp4_server_window.png)

### Client Window

![Client Window](screenshots/exp4_client_window.png)