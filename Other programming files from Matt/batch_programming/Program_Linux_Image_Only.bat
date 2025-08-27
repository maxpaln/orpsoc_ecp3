@echo off
echo =====================
echo Building new MCD File
echo =====================
C:\lscc\diamond\3.4_x64\bin\nt64\ddtcmd -oft -advanced -dev "LFE5UM-85F" -if "../../IP-LNB-Lattice/Lattice/IP_LNB_Lattice_impl/SAT_IP_IP_LNB_Lattice.bit" -format int -flashsize 64 -usermirror -userdata 1 -userfile "E:/work/customer/triax/1410/30_latest_build/Other programming files from Matt/Binaries/vmlinux-sw.bin" -address 0x00200000 -of "../Bitstreams/ECP5_and_Linux_v2.mcs"

echo =========================
echo Extracting Linux From MCS
echo =========================
set /a line_skip=0

if exist ..\Bitstreams\Linux_At_Address_0x200000.mcs (
  del ..\Bitstreams\Linux_At_Address_0x200000.mcs
)

set line_count=find /N ":020000040020DA" ..\Bitstreams\ECP5_and_Linux_v2.mcs
for /F %%l IN ('find /N ":020000040020DA" ..\Bitstreams\ECP5_and_Linux_v2.mcs') DO (
  if %%l NEQ ---------- (
    for /F "delims=][" %%m IN ("%%l") DO (
      set /a line_skip=%%m-1
    )
  )
)

for /F "skip=%line_skip%" %%s IN (..\Bitstreams\ECP5_and_Linux_v2.mcs) do (
  echo %%s>> ..\Bitstreams\Linux_At_Address_0x200000.mcs
)
echo Extraction Complete.
echo =================
echo Erasing FPGA SRAM
echo =================
C:\lscc\diamond\3.4_x64\bin\nt64\pgrcmd -infile ..\XCFs\SRAM_Erase_Only.xcf -cabletype usb -portaddress EZUSB-0 -logfile .\logs\programmer_sram_erase.log
echo ============================
echo Programming new Linux Binary
echo ============================
C:\lscc\diamond\3.4_x64\bin\nt64\pgrcmd -infile ..\XCFs\SPI_Flash_EPV_Linux_MCS.xcf -cabletype usb -portaddress EZUSB-0 -logfile .\logs\programmer_linux_binary.log
echo =======================
echo Issuing Refresh Command
echo =======================
C:\lscc\diamond\3.4_x64\bin\nt64\pgrcmd -infile ..\XCFs\SRAM_Refresh_Only.xcf -cabletype usb -portaddress EZUSB-0 -logfile .\logs\programmer_refresh_only.log
echo =====
echo Done!
echo =====
set /p null= "Hit Enter To Exit"
