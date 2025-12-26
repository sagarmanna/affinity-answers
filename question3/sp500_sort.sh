
URL=$1
curl -s $URL | awk -F, 'NR>1 {print $1","$2","$5}' | sort -t, -k3,3n