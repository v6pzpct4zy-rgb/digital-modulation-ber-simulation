function X = QPSK(B)

if mod(length(B), 2) == 0
    % Uzunluk çiftse devam et
    disp('Veri uzunluğu uygun. Devam ediliyor...');
else
    error('Veri uzunluğu çift olmalı.');
end
% 2-bitlik gruplara ayır (dibit)
dibits = reshape(B, 2, []).';  % her satır 1 dibit

% Dibitleri sayıya çevir (00→0, 01→1, 10→2, 11→3)
indices = bi2de(dibits, 'left-msb') + 1;

% Sembol haritası (Gray kodlu QPSK)
graysymbolMap = (1/sqrt(2)) * [-1-1j, -1+1j, 1-1j, 1+1j];

% Modülasyon
X = graysymbolMap(indices);
end
