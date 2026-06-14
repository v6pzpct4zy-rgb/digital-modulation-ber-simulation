% Rastgele 12 bit üret
B = randi([0 1], 12, 1);
disp('Giriş Bitleri (B):');
disp(B.');


SNR_dB = 0;
SNR = 10^(SNR_dB/10);
noisePower = 1/SNR; 
% BPSK
X_bpsk = BPSK(B);
Z_bpsk = (randn(size(X_bpsk)) + 1j*randn(size(X_bpsk))) * sqrt(noisePower/2);
Y_bpsk = ComplexAWGNChannel(X_bpsk, Z_bpsk);
B_hat_bpsk = DetectBPSK(Y_bpsk);

disp('--- BPSK ---');
disp('BPSK Çıkışı (kompleks semboller):');
disp(X_bpsk.');
disp('Tahmin Edilen Bitler (B_hat):');
disp(B_hat_bpsk);

% QPSK
X_qpsk = QPSK(B);
Z_qpsk = (randn(size(X_qpsk)) + 1j*randn(size(X_qpsk))) * sqrt(noisePower/2);
Y_qpsk = ComplexAWGNChannel(X_qpsk, Z_qpsk);
B_hat_qpsk = DetectQPSK(Y_qpsk);

disp('--- QPSK ---');
disp('QPSK Çıkışı (kompleks semboller):');
disp(X_qpsk.');
disp('Tahmin Edilen Bitler (B_hat):');
disp(B_hat_qpsk);

% 8PSK
X_8psk = EightPSK(B);
Z_8psk = (randn(size(X_8psk)) + 1j*randn(size(X_8psk))) * sqrt(noisePower/2);
Y_8psk = ComplexAWGNChannel(X_8psk, Z_8psk);
B_hat_8psk = DetectEightPSK(Y_8psk);

disp('--- 8PSK ---');
disp('8PSK Çıkışı (kompleks semboller):');
disp(X_8psk.');
disp('Tahmin Edilen Bitler (B_hat):');
disp(B_hat_8psk);

% 16-QAM
X_16qam = SixteenQAM(B);
Z_16qam = (randn(size(X_16qam)) + 1j*randn(size(X_16qam))) * sqrt(noisePower/2);
Y_16qam = ComplexAWGNChannel(X_16qam, Z_16qam);
B_hat_16qam = DetectSixteenQAM(Y_16qam);

disp('--- 16-QAM ---');
disp('16-QAM Çıkışı (kompleks semboller):');
disp(X_16qam.');
disp('Tahmin Edilen Bitler (B_hat):');
disp(B_hat_16qam);


    








