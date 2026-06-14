function B_hat = DetectEightPSK(Y)



grayOrder = [0 1 3 2 6 7 5 4];
phaseAngles = linspace(0, 2*pi - 2*pi/8, 8);
constellation = exp(1j * phaseAngles);
grayBitMap = [
    0 0 0;
    0 0 1;
    0 1 1;
    0 1 0;
    1 1 0;
    1 1 1;
    1 0 1;
    1 0 0
    ];

B_hat = zeros(1, 3 * length(Y));

for k = 1:length(Y)

    distances = zeros(1, length(constellation));

    for i = 1:length(constellation)
        distances(i) = abs(Y(k) - constellation(i));
    end
    [~, closestIndex] = min(distances);
 

    grayIndex = grayOrder(closestIndex) + 1;
    B_hat(3*k - 2 : 3*k) = grayBitMap(grayIndex, :);
end
end