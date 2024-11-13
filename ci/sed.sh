
#!/bin/bash
LIN_PASS="$1"
LIN_HASH="$2"
for var in `grep -rl --exclude-dir=ci "{{ lin_pass }}" ../*`
do 
sed -i 's|{{ lin_pass }}|'"$LIN_PASS"'|g' $var 
done

for var in `grep -rl --exclude-dir=ci "{{ lin_hash }}" ../*`
do
sed -i 's|{{ lin_hash }}|'"$LIN_HASH"'|g' $var
done
