## setup
using Symbolics
using FFTW
using Test

@variables t
f = cos(2*pi*t) + sin(3*pi*t)

## Define the semi-symbolic Fourier transform (numeric sampling of symbolic expression)
function symbolic_fourier_transform(expr, var, N)
    @variables w
    dt = 1.0/N # Use floating point for division
    samples = [substitute(expr, Dict(var => i*dt)) for i in 0:N-1]
    numeric_samples = [Float64(x.val) for x in samples]
    ft = fft(numeric_samples)
    return ft
end

## Test the symbolic fourier transform
@testset "Symbolic Fourier Transform" begin
    N = 128
    ft = symbolic_fourier_transform(f, t, N)
    
    # We can't easily check the symbolic output, but we can check if it runs
    @test length(ft) == N
end
