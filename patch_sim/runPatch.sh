for i in {1..9}; do  /usr/local/bin/slim -d rho=${i}/10 Patch.slim; done
for i in {1..9}; do  /usr/local/bin/slim -d rho=-${i}/10 Patch.slim; done
/usr/local/bin/slim -d rho=0.0 Patch.slim
