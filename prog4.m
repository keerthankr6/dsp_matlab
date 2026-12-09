clc;
clear all;
close all;

seq_x = input('Enter first sequence: ');
seq_h = input('Enter second sequence: ');

len_x = length(seq_x);
len_h = length(seq_h);
len_conv = len_x + len_h - 1;

pad_x = [seq_x, zeros(1, len_conv - len_x)];
pad_h = [seq_h, zeros(1, len_conv - len_h)];

fft_x = fft(pad_x);
fft_h = fft(pad_h);

fft_prod = fft_x .* fft_h;
conv_out = ifft(fft_prod);

disp('Linear convolution is:');
disp(conv_out);

subplot(3, 1, 1);
stem(0:len_x - 1, seq_x);
xlabel('Samples');
ylabel('Amplitude');
title('First Sequence');

subplot(3, 1, 2);
stem(0:len_h - 1, seq_h);
xlabel('Samples');
ylabel('Amplitude');
title('Second Sequence');

subplot(3, 1, 3);
stem(0:len_conv - 1, conv_out);
xlabel('Samples');
ylabel('Amplitude');
title('Linear Convolution');
