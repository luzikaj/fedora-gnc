# VPN: OpenConnect

OpenConnect connects to **Cisco AnyConnect / Secure Client** VPNs (and
GlobalProtect, Pulse / Ivanti, Fortinet), through NetworkManager like Wi-Fi.

## Add the VPN once

```
nm-connection-editor
```

**+** → **VPN** → *Cisco AnyConnect Compatible VPN (openconnect)* → **Gateway**:
the server's address (e.g. `vpn.example.com`) → **Save**. Or in the terminal:

```
nmcli connection add type vpn vpn-type openconnect con-name Work \
    vpn.data "gateway=vpn.example.com,protocol=anyconnect"
```

## Connect / disconnect

```
nmcli connection up Work --ask     # asks for user, password, second factor
nmcli connection down Work
```

A login that goes through a web page (single sign-on) opens a login window.
`nmcli connection show --active` shows whether it's up.

Without NetworkManager, in a terminal that stays open while connected:
`sudo openconnect --protocol=anyconnect vpn.example.com` (Ctrl + c ends it).

## If the company VPN refuses it

Some VPNs check the computer before letting it in (Cisco's "posture" or
HostScan) and accept only Cisco's own Secure Client. Then install the client
your IT gives you (an `.rpm`); OpenConnect stays for other VPNs.
