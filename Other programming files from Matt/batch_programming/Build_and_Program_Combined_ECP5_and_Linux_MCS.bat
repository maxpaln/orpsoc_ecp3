@echo off
echo =====================
echo Building new MCS File
echo =====================
C:\lscc\diamond\3.4_x64\bin\nt64\ddtcmd -oft -advanced -dev "LFE5UM-85F" -if "../../IP-LNB-Lattice/Lattice/IP_LNB_Lattice_impl/SAT_IP_IP_LNB_Lattice.bit" -format int -flashsize 64 -usermirror -userdata 1 -userfile "E:/work/customer/triax/1410/30_latest_build/Other programming files from Matt/Binaries/vmlinux-sw.bin" -address 0x00200000 -of "../Bitstreams/ECP5_and_Linux_v2.mcs"
echo =================
echo Erasing FPGA SRAM
echo =================
C:\lscc\diamond\3.4_x64\bin\nt64\pgrcmd -infile ..\XCFs\SRAM_Erase_Only.xcf -cabletype usb -portaddress EZUSB-0 -logfile .\logs\programmer_sram_erase.log
echo ==================================
echo Programming new FPGA and Linux MCS
echo ==================================
C:\lscc\diamond\3.4_x64\bin\nt64\pgrcmd -infile ..\XCFs\SPI_Flash_EPV_ECP5_and_Linux_MCS.xcf -cabletype usb -portaddress EZUSB-0 -logfile .\logs\programmer_fpga_and_linux_mcs.log
echo =======================
echo Issuing Refresh Command
echo =======================
C:\lscc\diamond\3.4_x64\bin\nt64\pgrcmd -infile ..\XCFs\SRAM_Refresh_Only.xcf -cabletype usb -portaddress EZUSB-0 -logfile .\logs\programmer_refresh_only.log
echo =====
echo Done!
echo =====
set /p null= "Hit Enter To Exit"
