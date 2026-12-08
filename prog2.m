clc;
clear all;
close all;

seq_x = [1 2 3];
seq_h = [1 2 3 4];

len_x = length(seq_x);
len_h = length(seq_h);
len_conv = len_x + len_h -1;

conv_out = zeros(1,len_conv);

for ind_x = 1:len_x
    for ind_h = 1:len_h
        conv_out(ind_x + ind_h -1) = conv_out(ind_x + ind_h -1) + seq_x(ind_x) * seq_h(ind_h);
    end
end

disp('The Convolution is :');
disp(conv_out);

subplot(3,1,1);
stem(0:len_x-1,seq_x);
xlabel('Samples');
ylabel('Amplitude');
title('First Sequence');


subplot(3,1,2);
stem(0:len_h-1,seq_h);
xlabel('Samples');
ylabel('Amplitude');
title('Second Sequence');


subplot(3,1,3);
stem(0:len_conv-1,conv_out);
xlabel('Samples');
ylabel('Amplitude');
title('Convolution');

