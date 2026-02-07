# %% setup
import numpy as np
import matplotlib.pyplot as plt
from scipy.fft import rfft, rfftfreq

#%%
N = 1000
T = 1.0 / 800.0
x = np.linspace(0.0, N*T, N, endpoint=False)
k1=50.0 * 2.0*np.pi
k2=80.0 * 2.0*np.pi
y = np.sin(k1*x) + 0.5*np.sin(k2*x)
#%% 'rfft' exploits symmetry of real inputs
yf = rfft(y)
xf = rfftfreq(N, T)
# %%
amplitude = 2 * np.abs(yf) / N

plt.plot(xf, amplitude)
plt.grid()
plt.show()

# %% Incertitude
# There is a fundamental inverse relationship between the resolution in the time domain (your y signal)
# and the resolution in the frequency domain (your yf FFT result).
# This is often called the Uncertainty Principle of signal processing.
# Here's the breakdown:
# 1. Frequency Resolution (Δf): This is the spacing between the frequency bins in your yf array.
# It determines how close two frequencies can be and still be distinguished as separate peaks.
# It's calculated as: Δf = fs / N
# fs: The sampling rate of your original signal y.
# N: The total number of samples in y.
# 2. Time Resolution (Δt): This is the time interval between consecutive samples in your y signal.
# It's simply the inverse of the sampling rate.
# It's calculated as: Δt = 1 / fs
# The Inverse Relationship
# The key insight comes from looking at the total duration of your signal, T:
# T = N * Δt (Total samples * time between samples)
# If you substitute fs = 1 / Δt and N = T / Δt into the frequency resolution formula, you get:
# Δf = (1 / Δt) / (T / Δt) = 1 / T
# So, Δf = 1 / T.
# This simple equation tells you everything:
# To get a finer frequency resolution (a smaller Δf, so you can distinguish between closer frequency peaks),
# you must increase the total observation time T of your signal.
# Conversely, if you only have a short duration T of a signal, your frequency resolution will be coarse (a large Δf).
# In short: you cannot have infinite resolution in both the time and frequency domains simultaneously.
# Improving one comes at the expense of the other.