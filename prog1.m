clc;
clear all;
close all;

n = -20:1:20;

sig_sine = sin((2*pi*n)/2);
sig_cos = cos((2*pi*n)/2);

sig_add = sig_sine + sig_cos;
sig_mult = sig_sine.*sig_cos;
sig_scale = sig_sine*2;



subplot(5,1,1)
stem(n,sig_sine)
xlabel('Samples')
ylabel('Amplitude')
title('Sine Signal')

subplot(5,1,2)
stem(n,sig_cos)
xlabel('Samples')
ylabel('Amplitude')
title('Cosine Signal')

subplot(5,1,3)
stem(n,sig_add)
xlabel('Samples')
ylabel('Amplitude')
title('Signal Addition')

subplot(5,1,4)
stem(n,sig_mult)
xlabel('Samples')
ylabel('Amplitude')
title('Signal Multiplication')

subplot(5,1,5)
stem(n,sig_scale)
xlabel('Samples')
ylabel('Amplitude')
title('Signal Scaling')
