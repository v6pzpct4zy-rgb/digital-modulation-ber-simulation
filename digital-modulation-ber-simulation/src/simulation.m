% --- Simulation Parameters ---
M_values = 1:1000; % Number of simulation runs  (Adjust M_values for desired convergence observation)
bits_per_run = 1000; % Number of bits to transmit in each run
SNR_dB = 5; % Fixed Signal-to-Noise Ratio in dB 
SNR = 10^(SNR_dB/10); % Convert SNR from dB to linear scale 

% Initialize arrays to store running BERs
running_ber_bpsk = zeros(size(M_values));
running_ber_qpsk = zeros(size(M_values));
running_ber_8psk = zeros(size(M_values));
running_ber_16qam = zeros(size(M_values));

total_errors_bpsk = 0;
total_errors_qpsk = 0;
total_errors_8psk = 0;
total_errors_16qam = 0;

total_bits_bpsk = 0;
total_bits_qpsk = 0;
total_bits_8psk = 0;
total_bits_16qam = 0;

fprintf('Running simulations for SNR = %d dB...\n', SNR_dB);

for m_run = M_values
    % Generate random input bits 
    B = randi([0 1], 1, bits_per_run); % Ensure B is a row vector for consistent reshaping

    % --- BPSK Simulation ---
    X_bpsk = BPSK(B);
    noisePower_bpsk = 1 / SNR; % Noise power for BPSK (Es/No = 1/SNR)
    Z_bpsk = (randn(size(X_bpsk)) + 1j*randn(size(X_bpsk))) * sqrt(noisePower_bpsk/2); % Complex AWGN 
    Y_bpsk = ComplexAWGNChannel(X_bpsk, Z_bpsk);
    B_hat_bpsk = DetectBPSK(Y_bpsk); 

    num_errors_bpsk = sum(B ~= B_hat_bpsk);
    total_errors_bpsk = total_errors_bpsk + num_errors_bpsk;
    total_bits_bpsk = total_bits_bpsk + length(B);
    running_ber_bpsk(m_run) = total_errors_bpsk / total_bits_bpsk;

    % --- QPSK Simulation ---
    num_qpsk_bits = bits_per_run;
    if mod(num_qpsk_bits, 2) ~= 0
        num_qpsk_bits = num_qpsk_bits - 1; 
        B_qpsk = B(1:num_qpsk_bits);
    else
        B_qpsk = B;
    end
    X_qpsk = QPSK(B_qpsk);
    noisePower_qpsk = 1 / SNR; 
    Z_qpsk = (randn(size(X_qpsk)) + 1j*randn(size(X_qpsk))) * sqrt(noisePower_qpsk/2); 
    Y_qpsk = ComplexAWGNChannel(X_qpsk, Z_qpsk); 
    B_hat_qpsk = DetectQPSK(Y_qpsk);

    num_errors_qpsk = sum(B_qpsk ~= B_hat_qpsk);
    total_errors_qpsk = total_errors_qpsk + num_errors_qpsk;
    total_bits_qpsk = total_bits_qpsk + length(B_qpsk);
    running_ber_qpsk(m_run) = total_errors_qpsk / total_bits_qpsk;

    % --- 8-PSK Simulation ---
    % 8-PSK transmits 3 bits per symbol. Ensure input bits are a multiple of 3.
    num_8psk_bits = bits_per_run;
    if mod(num_8psk_bits, 3) ~= 0
        num_8psk_bits = num_8psk_bits - mod(num_8psk_bits, 3);
        B_8psk = B(1:num_8psk_bits);
    else
        B_8psk = B;
    end
    X_8psk = EightPSK(B_8psk);
    noisePower_8psk = 1 / SNR;
    Z_8psk = (randn(size(X_8psk)) + 1j*randn(size(X_8psk))) * sqrt(noisePower_8psk/2); 
    Y_8psk = ComplexAWGNChannel(X_8psk, Z_8psk); 
    B_hat_8psk = DetectEightPSK(Y_8psk); 

    num_errors_8psk = sum(B_8psk ~= B_hat_8psk);
    total_errors_8psk = total_errors_8psk + num_errors_8psk;
    total_bits_8psk = total_bits_8psk + length(B_8psk);
    running_ber_8psk(m_run) = total_errors_8psk / total_bits_8psk;

    % --- 16-QAM Simulation ---

    num_16qam_bits = bits_per_run;
    if mod(num_16qam_bits, 4) ~= 0
        num_16qam_bits = num_16qam_bits - mod(num_16qam_bits, 4);
        B_16qam = B(1:num_16qam_bits);
    else
        B_16qam = B;
    end
    X_16qam = SixteenQAM(B_16qam);
    noisePower_16qam = 1 / SNR;
    Z_16qam = (randn(size(X_16qam)) + 1j*randn(size(X_16qam))) * sqrt(noisePower_16qam/2); 
    Y_16qam = ComplexAWGNChannel(X_16qam, Z_16qam); 
    B_hat_16qam = DetectSixteenQAM(Y_16qam); 

    num_errors_16qam = sum(B_16qam ~= B_hat_16qam);
    total_errors_16qam = total_errors_16qam + num_errors_16qam;
    total_bits_16qam = total_bits_16qam + length(B_16qam);
    running_ber_16qam(m_run) = total_errors_16qam / total_bits_16qam;
end

% --- Plotting Results ---
figure;
semilogy(M_values, running_ber_bpsk, 'b-', 'LineWidth', 1.5);
hold on;
semilogy(M_values, running_ber_qpsk, 'r-', 'LineWidth', 1.5);
semilogy(M_values, running_ber_8psk, 'g-', 'LineWidth', 1.5);
semilogy(M_values, running_ber_16qam, 'm-', 'LineWidth', 1.5);
grid on;
xlabel('Number of Simulation Runs (M)');
ylabel('Running Bit Error Rate (BER)');
title(sprintf('Running BER vs. M for SNR = %d dB', SNR_dB));
legend('BPSK', 'QPSK', '8-PSK', '16-QAM', 'Location', 'best');
xlim([1 M_values(end)]);

fprintf('\nFinal BER estimates for SNR = %d dB:\n', SNR_dB);
fprintf('  BPSK: %.6f\n', running_ber_bpsk(end));
fprintf('  QPSK: %.6f\n', running_ber_qpsk(end));
fprintf('  8-PSK: %.6f\n', running_ber_8psk(end));
fprintf('  16-QAM: %.6f\n', running_ber_16qam(end));