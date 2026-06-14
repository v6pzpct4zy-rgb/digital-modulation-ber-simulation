function Y = ComplexAWGNChannel(X, Z)
    % X: The complex signal sent (e.g. after modulation)
    % Z: Complex AWGN (Additive White Gaussian Noise)
    % Y: The signal observed at the receiver (X + noise)
    Y = X + Z; % Channel model: Y[n] = X[n] + Z[n]
end
