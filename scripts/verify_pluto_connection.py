import adi 

# Connect to PlutoSDR

try: 
    sdr = adi.Pluto("ip:192.168.2.1")
except Exception: 
    sdr = adi.Pluto("usb:")


# R/W basic radio settings
sdr.rx_lo = int(2.4e9) # Set the RX L0 frequency to 2.4 GHz
print(f"Connected! RX L0 set to: {sdr.rx_lo / 1e6} Hz")

# Capture a buffer of complex IQ samples
samples = sdr.rx()
print(f"Successfully received {len(samples)} samples")

