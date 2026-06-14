function X = EightPSK(B)
if mod(length(B), 3) ~= 0
    error('Veri uzunluğu çift olmalı.');
end

% 3-bitlik gruplara ayır (tribit)
tribits = reshape(B, 3, []).';  % her satır 1 tribit

% Tribitleri sayıya çevir (000→0 ... 111→7)
decimalIndices = bi2de(tribits, 'left-msb');
% Gray kod sıralamasına göre faz indisleri (0–7)
% Gray sırası: [000 001 011 010 110 111 101 100] → [0 1 3 2 6 7 5 4]
grayOrder = [0 1 3 2 6 7 5 4];

% Faz açıları (birim çember, 8 eşit bölge)
phaseAngles = linspace(0, 2*pi - 2*pi/8, 8);

% Gray kod sırasına göre faz eşlemesi
symbolMap = exp(1j * phaseAngles(grayOrder + 1));  % +1 çünkü MATLAB dizinleri 1'den başlar

% Modülasyon
X = symbolMap(decimalIndices + 1);  % +1 yine dizin için
end