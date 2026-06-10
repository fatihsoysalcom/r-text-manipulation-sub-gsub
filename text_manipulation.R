## R'da Metin Manipülasyonu: sub() ve gsub() Fonksiyonları

# Örnek metin verisi
metin <- "Bu, R'da metin manipülasyonu için harika bir örnektir. R, metin işleme konusunda güçlüdür. R, R, R."

# sub() fonksiyonu: İlk eşleşmeyi değiştirme
# 'R' kelimesini 'Python' ile değiştir, sadece ilkini.
metin_sub <- sub("R", "Python", metin)
cat("sub() ile ilk eşleşme değiştirildi:", metin_sub, "\n\n")

# gsub() fonksiyonu: Tüm eşleşmeleri değiştirme
# 'R' kelimesini 'Python' ile değiştir, tümünü.
metin_gsub <- gsub("R", "Python", metin)
cat("gsub() ile tüm eşleşmeler değiştirildi:", metin_gsub, "\n\n")

# Farklı bir örnek: Sayıları kaldırma
veri_sayili <- "Ürün kodu: ABC-123, Miktar: 45, Fiyat: 99.99 TL"

# sub() ile ilk sayıyı kaldırma (bu senaryoda pek kullanışlı değil ama gösterim amaçlı)
veri_sub_sayi <- sub("[0-9]+", "", veri_sayili)
cat("sub() ile ilk sayı kaldırıldı:", veri_sub_sayi, "\n\n")

# gsub() ile tüm sayıları kaldırma
veri_gsub_sayi <- gsub("[0-9]+", "", veri_sayili)
cat("gsub() ile tüm sayılar kaldırıldı:", veri_gsub_sayi, "\n\n")

# Daha karmaşık desenler: Özel karakterleri kaldırma
metin_ozel <- "Bu metin! @#$ bazı özel karakterler içeriyor."

# Özel karakterleri kaldırma (alfanümerik olmayanları)
metin_temiz <- gsub("[^[:alnum:][:space:]]", "", metin_ozel)
cat("Özel karakterler kaldırıldı:", metin_temiz, "\n")
