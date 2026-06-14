function X = BPSK(B)
    % B: A bit sequence of 0s and 1s
    X = zeros(size(B)); 
    for i = 1:length(B)
        if B(i) == 0
            X(i) = -1;
        else
            X(i) = +1;
        end
    end
end
