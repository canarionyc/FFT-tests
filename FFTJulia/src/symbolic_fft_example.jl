##
using Symbolics
using FFTW
using Plots

# Define a more complex symbolic expression
@variables t
f = sin(5*pi*t) * exp(-t^2) + cos(10*pi*t)

## Time domain
N = 256
T = 2.0
dt = T/N
time_vec = 0:dt:(T-dt)

## Substitute symbolic variable with time values
f_numeric = [substitute(f, Dict(t => val)) for val in time_vec]
f_eval = [Float64(x.val) for x in f_numeric]

## Perform FFT
ft = fft(f_eval)
freqs = fftfreq(N, 1/dt)

# Plotting
p1 = plot(time_vec, f_eval, title="Original Signal", xlabel="Time (s)", ylabel="Amplitude", legend=false)
p2 = plot(freqs, abs.(ft), title="Fourier Transform", xlabel="Frequency (Hz)", ylabel="Magnitude", xlim=(-20, 20), legend=false)

plot(p1, p2, layout=(2,1))

# Save the plot
savefig("symbolic_fft_plot.png")

println("Symbolic FFT example finished. Plot saved to symbolic_fft_plot.png")
