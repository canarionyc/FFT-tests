##
using FFTW
A = rand(ComplexF64, 1024)
##
P = plan_fft!(A) # Measure best algorithm once
out = P * A            # Execute efficiently many times

## Alternatively, use plan_fft to create a plan without modifying A
B = rand(ComplexF64, 1024)
P = plan_fft(B)
out = P * B 

println("FFT plan created and executed successfully.")