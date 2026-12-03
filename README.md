# Uesing renode simulator and python PD to test
### RENODE
```
1. install renode
https://builds.renode.io/renode-latest.windows-portable.zip

2. cpoy sim_h7.resc and stm32h7a3_pwr.repl to install folder
3. update .elf location in sim_h7.resc
sysbus LoadELF @C:\Users\105799\Desktop\osdp_test\osdp_test\Debug\osdp_test.elf

4. execute renode in powershell
5. execute a command in renode monitor
(monitor) include @D:\Program\renode-latest.windows-portable\renode_1.17.1+20261202gite54aa9
c54-portable\sim_h7.resc
```

### python PD 
```
python virtual_pd.py
```

# Test result
![test](python_pd.png)  
![test](renode_stm32.png)