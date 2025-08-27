@echo off
echo =================
echo Erasing FPGA SRAM
echo =================
C:\lscc\diamond\3.7_x64\bin\nt64\pgrcmd -infile ..\XCFs\SRAM_Erase_Only.xcf -cabletype usb -portaddress EZUSB-0 -logfile .\logs\programmer_sram_erase.log
echo ==================================
echo Programming FPGA Image
echo ==================================
C:\lscc\diamond\3.7_x64\bin\nt64\pgrcmd -infile ..\XCFs\SPI_Flash_EPV_Latest_ECP5_Bitstream_0x0.xcf -cabletype usb -portaddress EZUSB-0 -logfile .\logs\programmer_update_fpga_image.log
echo =======================
echo Issuing Refresh Command
echo =======================
C:\lscc\diamond\3.7_x64\bin\nt64\pgrcmd -infile ..\XCFs\SRAM_Refresh_Only.xcf -cabletype usb -portaddress EZUSB-0 -logfile .\logs\programmer_refresh_only.log
echo =====
echo Done!
echo =====
set /p null= "Hit Enter To Exit"
