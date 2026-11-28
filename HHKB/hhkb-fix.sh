#/bin/bash

#keep in mind name of the bluetooth device is different, as for mine its D4:BB:CA:44:F3:F0 you can check it by using bluetoothctl 
#chmod +x for manual scripting , another note there are different chmod scripting types depending on the usage.

bluetoothctl disconnect D4:BB:CA:44:F3:F0 

bluetoothctl power off && sleep 0.5 && bluetooth power on 

bluetoothctl connect D4:BB:CA:44:F3:F0 



