global.cputemp += (global.cpuusage/15)/60
//if (global.cputemp > 80) {global.cpuusage -= (global.cpuusage/16)/30} 
//global.cpuusage += 0.1+((1-global.cputemp/10)/60 ) 
global.cpuusage += (-log10((global.cputemp / 100)+ 0.1) - 0.045) / 60