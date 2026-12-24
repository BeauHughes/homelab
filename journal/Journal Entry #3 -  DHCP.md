1. Walk through DHCP's four steps (DORA). Why does a client on another subnet need a relay?

Disover - The client has no IP yet (0.0.0.0), so it broadcasts to 255.255.255.255 (UDP 67) looking for available DHCP servers.
Offer - The server(s) receive a candidate IP and reply with lease terms (IP,subnet mask, gateway, DNS, leas time).
Request - Client broadcasts which server's offer it accepts (broadcasting lets any other offering servers know to release their holds).
Acknowledge - Chosen server commits the lease, updates its database, and sends the final ACK (or NAK if the IP is no longer valid).

DHCP traffic relies on Layer 2 broadcasts, and routers do not forward broadcasts across busnets. A DHCP relay agent catches the local broadcast, stamps its own interface IP into the field, and forwards the packet as a unicast to the DHCP server. The server picks up the matching subnet scope and returns the reply to the relay, which delivers it to the client. 

2. What does DHCP option 006 do, and what breaks if it hands clients 8.8.8.8?

DHCP Option 006 specifices the IP address(es) of the DNS servers clients should query.

If you hand internal clients 8.8.8.8 (Google Public DNS) instead of your internal DNS servers, internal name reoslution breaks.

3. Why run two domain controllers instead of one?

A single DC is a single point of failure for identity and name resolution.

Advantages of running more than 1: High availability, zero downtime maintenance, load distribution, disaster recovery cushion.

4. What happens if the PDC Emulator goes down?

There are usually no immediate blackouts, existing cached logons may keep working, but other functions degrade such as: password changes and lockouts, time synchronization breaks, admin / policy stalls.