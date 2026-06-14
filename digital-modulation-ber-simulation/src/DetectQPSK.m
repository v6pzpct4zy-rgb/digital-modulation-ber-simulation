function B_hat = DetectQPSK(Y)
    B_hat = zeros(1, 2 * length(Y));

    for i = 1:length(Y)

        I = real(Y(i));
        Q = imag(Y(i));

        % I ve Q bileşenlerine göre karar
        if I > 0 && Q > 0
            bits = [1 1]; % 11
        elseif I > 0 && Q <= 0
            bits = [1 0]; % 10
        elseif I <= 0 && Q > 0
            bits = [0 1]; % 01
        else
            bits = [0 0]; % 00
        end
        B_hat(2*i - 1 : 2*i) = bits;
    end
end
