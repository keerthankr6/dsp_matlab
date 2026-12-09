clc;
clear all;
close all;

fs = 8000;
fc = 1000;
num_taps = 51;

win_hamming = hamming(num_taps);
norm_fc = fc / (fs / 2);
fir_coeff = fir1(num_taps - 1, norm_fc, 'low', win_hamming);

fvtool(fir_coeff, 1);

figure;
freqz(fir_coeff, 1, 1024, fs);
title('Magnitude and Phase Response');

figure;
stem(0:length(fir_coeff) - 1, fir_coeff, 'filled');
xlabel('n');
ylabel('h[n]');
title('Impulse Response of the Low-Pass FIR Filter');

time_vec = 0 : 1/fs : 0.01;
sig_in = sin(2 * pi * 500 * time_vec) + sin(2 * pi * 2000 * time_vec);
sig_filt = filter(fir_coeff, 1, sig_in);

figure;
subplot(2, 1, 1);
plot(time_vec, sig_in);
title('Input Signal (500 Hz + 2 kHz)');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(2, 1, 2);
plot(time_vec, sig_filt);
title('Filtered Signal (500 Hz Passed, 2 kHz Attenuated)');
xlabel('Time (s)');
ylabel('Amplitude');
