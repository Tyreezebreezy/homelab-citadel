# Excerpt: only the Docker management container may reach the socket proxy on 2375.
R="-p tcp -m conntrack --ctorigdstport 2375 --ctdir ORIGINAL ! -s 192.0.2.112/32 -j DROP"
iptables -C DOCKER-USER $R 2>/dev/null || iptables -I DOCKER-USER $R
