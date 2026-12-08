clc;
clear all;
close all;

time_seq = [1, 1, 0, 0];
num_points = length(time_seq);
dft_out = zeros(1, num_points);

for freq_idx = 1:num_points
    dft_out(freq_idx) = 0;
    for time_idx = 1:num_points
        dft_out(freq_idx) = dft_out(freq_idx) + time_seq(time_idx) * exp(-1i * 2 * pi * (freq_idx - 1) * (time_idx - 1) / num_points);
    end
end

disp('DFT output is:');
disp(dft_out);

freq_bins = 0:num_points - 1;

subplot(3, 1, 1);
stem(freq_bins, time_seq);
xlabel('Samples (n)');
ylabel('Amplitude');
title('Input Sequence');

mag_spec = abs(dft_out);
disp('Magnitude is:');
disp(mag_spec);

subplot(3, 1, 2);
stem(freq_bins, mag_spec);
xlabel('Frequency Bin (k)');
ylabel('Magnitude');
title('Magnitude Spectrum');

phase_spec = angle(dft_out);
disp('Phase is:');
disp(phase_spec);

subplot(3, 1, 3);
stem(freq_bins, phase_spec);
xlabel('Frequency Bin (k)');
ylabel('Phase (Radians)');
title('Phase Spectrum');