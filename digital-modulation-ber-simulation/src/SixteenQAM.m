function X = SixteenQAM(B)
if mod(length(B), 4) ~= 0
    error('Giriş veri vektörünün uzunluğu 4''ün katı olmalıdır.');
end

numSymbols = length(B) / 4;
X = zeros(1, numSymbols);  % Çıkış vektörü

for i = 1:numSymbols
    bits = B((i-1)*4 + 1 : i*4);  % 4 bit al (örneğin: [1 0 0 1])

% I ve Q bit çiftlerini al    
    I_bits = sprintf('%d%d', bits(1), bits(2)); % örn: '10'
    Q_bits = sprintf('%d%d', bits(3), bits(4)); % örn: '11'


% I bileşeni için seviye ata
switch I_bits
    case '00'
        I = -3;
    case '01'
        I = -1;
    case '11'
        I = 1;
    case '10'
        I = 3;
otherwise
    error('Geçersiz I bitleri');
end

% Q bileşeni için seviye ata
switch Q_bits
    case '00'
        Q = -3;
    case '01'
        Q = -1;
    case '11'
        Q = 1;
    case '10'
        Q = 3;
    otherwise
        error('Geçersiz Q bitleri');
end

% Karmaşık sembolü oluştur
    X(i) = I + 1j * Q;
end

% Ortalama güç 10 → normalize et
X = X / sqrt(10);
end
