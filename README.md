# Host a Remote Web Terminal on your Android device without root or Shizuku.

## Install Termux: https://f-droid.org/packages/com.termux/

Download the scripts `install_dependencies_terminal.sh`, `setup_terminal.sh`, `update_terminal.sh`, `start_terminal.sh`, `stop_terminal.sh` and `uninstall_terminal.sh`.

Open Termux and run `termux-setup-storage` then open your file manager and add all of the scripts into the Termux directory.

Run the following in this specific order:

### Allow executing the scripts
```bash
chmod +x install_dependencies_terminal.sh
chmod +x setup_terminal.sh
chmod +x update_terminal.sh
chmod +x start_terminal.sh
chmod +x stop_terminal.sh
chmod +x uninstall_terminal.sh
```

### Now run the scripts in the following order:
```bash
./install_dependencies_terminal.sh
./setup_terminal.sh
./start_terminal.sh
```

### To stop the instance, run this command:
```bash
./stop_terminal.sh
```

### To update the instance, run this command:
```bash
./update_terminal.sh
```

Once you're done, head to `http://127.0.0.1:7681` and log in using the username and password you set during `./setup_terminal.sh`.

### To uninstall the instance, run this command:
```bash
chmod +x uninstall_terminal.sh
./uninstall_terminal.sh
```

> **Tip for Android clients:** Typing in a browser-based terminal from a phone keyboard can feel laggy due to mobile autocorrect/IME buffering. For smooth remote terminal typing from another phone, use **Tailscale** (https://f-droid.org/packages/com.tailscale.ipn/) with OpenSSH (`sshd` on port `8022`) and a native SSH app like Termius or JuiceSSH.

---

## Link it to a Domain via `cloudflared` (Cloudflare Tunnel)

If you own a domain managed on **Cloudflare**, you can securely expose your web terminal over HTTPS (e.g., `https://admin.yourdomain.com`) with no port forwarding required.

### 1. Install `cloudflared`
```bash
pkg install -y cloudflared
```

### 2. Log in to your Cloudflare account
```bash
cloudflared tunnel login
```
Open the link printed in Termux in your browser and authorize your domain.

### 3. Create a Tunnel and DNS Route
Replace `my-tunnel` and `admin.yourdomain.com` with your own tunnel name and subdomain:
```bash
cloudflared tunnel create my-tunnel
cloudflared tunnel route dns my-tunnel admin.yourdomain.com
```
*(Take note of the **Tunnel ID** printed when creating the tunnel).*

### 4. Configure the Tunnel
Create `~/.cloudflared/config.yml` and replace `<TUNNEL_ID>` and `admin.yourdomain.com` with your own values:
```bash
mkdir -p ~/.cloudflared
cat << 'EOF' > ~/.cloudflared/config.yml
tunnel: <TUNNEL_ID>
credentials-file: /data/data/com.termux/files/home/.cloudflared/<TUNNEL_ID>.json

ingress:
  - hostname: admin.yourdomain.com
    service: http://127.0.0.1:7681
  - service: http_status:404
EOF
```

### 5. Start the Tunnel
Run this to keep Android awake and launch the tunnel in the background:
```bash
termux-wake-lock
nohup cloudflared tunnel run my-tunnel > ~/.cloudflared/tunnel.log 2>&1 &
```

Once running, open **`https://admin.yourdomain.com`** in any browser and sign in with your `ttyd` credentials.

> **Security Note:** Always use a strong password in `./setup_terminal.sh`. For extra protection when exposing a shell to the public internet, add a **Cloudflare Zero Trust Access** policy in front of `admin.yourdomain.com` so visitors must verify an email PIN before even reaching the `ttyd` login prompt.
