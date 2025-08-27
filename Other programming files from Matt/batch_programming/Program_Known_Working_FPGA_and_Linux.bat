@echo off
echo =================
echo Erasing FPGA SRAM
echo =================
C:\lscc\diamond\3.4_x64\bin\nt64\pgrcmd -infile ..\XCFs\SRAM_Erase_Only.xcf -cabletype usb -portaddress EZUSB-0 -logfile .\logs\programmer_sram_erase.log
echo ==================================
echo Programming FPGA Image
echo ==================================
C:\lscc\diamond\3.4_x64\bin\nt64\pgrcmd -infile ..\XCFs\SPI_Flash_EPV_Known_Working_ECP5_and_Linux_MCS.xcf -cabletype usb -portaddress EZUSB-0 -logfile .\logs\programmer_write_known_working_fpga_and_linux.log
echo =======================
echo Issuing Refresh Command
echo =======================
C:\lscc\diamond\3.4_x64\bin\nt64\pgrcmd -infile ..\XCFs\SRAM_Refresh_Only.xcf -cabletype usb -portaddress EZUSB-0 -logfile .\logs\programmer_refresh_only.log
echo =====
echo Done!
echo =====
set /p null= "Hit Enter To Exit"
