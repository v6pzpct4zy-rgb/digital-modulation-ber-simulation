function B_hat = DetectSixteenQAM(Y)

% 16-QAM Gray kodlu takımyıldızı oluşturuyoruz
levels = [-3, -1, 1, 3];
normalizationFactor = sqrt(10);  % Ortalama güç için normalizasyon
    
% Takımyıldız noktaları (16 kompleks sembol)
constellation = zeros(1,16);
bitMap = zeros(16,4); % Her sembol için 4 bit
    
% Gray kod dizileri 16'lık (satır: sembol indeksi, sütun: bitler)
% Yukarıdaki tabloya göre:
grayCodes = [
    0 0 0 0;
    0 0 0 1;
    0 0 1 1;
    0 0 1 0;
    0 1 0 0;
    0 1 0 1;
    0 1 1 1;
    0 1 1 0;
    1 1 0 0;
    1 1 0 1;
    1 1 1 1;
    1 1 1 0;
    1 0 0 0;
    1 0 0 1;
    1 0 1 1;
    1 0 1 0];
    
% Tüm sembolleri oluştur (I + jQ), normalize et
idx = 1;
for i = 1:4
    for q = 1:4
        constellation(idx) = (levels(i) + 1j*levels(q)) / normalizationFactor;
        bitMap(idx,:) = grayCodes(idx,:);
        idx = idx + 1;
    end
end
    
% Algılanan bitler için boş vektör
B_hat = zeros(1, length(Y)*4);
    
% Her alınan sembol için
for k = 1:length(Y)
% Alınan sembol ile tüm ideal semboller arası mesafeyi hesapla
    distances = abs(Y(k) - constellation);
        
% En yakın sembolü bul
    [~, minIdx] = min(distances);
        
% İlgili Gray kodlu bitleri atama
    B_hat((k-1)*4 + 1 : k*4) = bitMap(minIdx,:);
end

end
