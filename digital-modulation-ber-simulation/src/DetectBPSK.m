function B_hat = DetectBPSK(Y)
    B_hat = zeros(1, length(Y)); % Çıkış vektörü (bitler)

    for i = 1:length(Y)
        if real(Y(i)) > 0
            B_hat(i) = 1;
        else
            B_hat(i) = 0;
        end
    end
end
