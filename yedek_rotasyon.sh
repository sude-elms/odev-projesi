#!/bin/bash
################################################################################
# ÖDEV 03 — Dosya Türü Organizasyon Aracı
# 
# GRUP ÜYELERİ:
# 15 - 25903003 - BÜŞRA SENA MUTLU 
# 16 - 25903006 - ESMANUR DİNÇER 
# 17 - 25903009 - CEMRE SU GENÇ 
# 18 - 25903012 - MUHAMMED HAKTAN SAZÇALAN 
# 19 - 25903015 - SEVİM ÇELİK 
# 20 - 25904002 - SALİH GÖKAY KÖKSAL 
# 21 - 25904005 - SUDE ELMAS AYKIRI
################################################################################

# =============================================================================
# 9. Fonksiyon kullanımı
# =============================================================================
baslik_yaz() {
    local baslik="$1"
    echo ""
    echo "--------------------------------------------------"
    echo ">>> $baslik"
    echo "--------------------------------------------------"
}

# =============================================================================
# 1. Argüman kontrolü
# =============================================================================
baslik_yaz "ADIM 1: Argüman Kontrolü"
if [ -z "$1" ]; then
    echo "HATA: Düzenlenecek dizin yolunu girmediniz!"
    echo "Kullanım: $0 <dizin_yolu>"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "HATA: '$1' adında bir dizin bulunamadı!"
    exit 1
fi
HEDEF_DIZIN="$1"

# =============================================================================
# 2. Çalışma dizini hazırlama
# =============================================================================
baslik_yaz "ADIM 2: Çalışma Dizini Hazırlama"
RAPOR_YOLU="$HOME/organize_rapor"
if [ -d "$RAPOR_YOLU" ]; then
    rm -rf "$RAPOR_YOLU"
    echo "Eski rapor dizini silindi."
fi
mkdir -p "$RAPOR_YOLU"
echo "Yeni çalışma dizini oluşturuldu: $RAPOR_YOLU"

# =============================================================================
# 3. Toplam dosya sayma
# =============================================================================
baslik_yaz "ADIM 3: Toplam Dosya Sayma"
TOPLAM_SAYI=$(find "$HEDEF_DIZIN" -maxdepth 1 -type f | wc -l)
echo "Toplam dosya: $TOPLAM_SAYI"

# =============================================================================
# 4. En büyük dosya
# =============================================================================
baslik_yaz "ADIM 4: En Büyük Dosya"
if [ "$TOPLAM_SAYI" -gt 0 ]; then
    # du hatasını engellemek için yönlendirme eklendi
    EN_BUYUK=$(find "$HEDEF_DIZIN" -maxdepth 1 -type f -exec du -h {} + 2>/dev/null | sort -rh | head -n 1)
    echo "En büyük dosya bilgisi: $EN_BUYUK"
else
    echo "Dizinde dosya bulunamadığı için hesaplanamadı."
fi

# =============================================================================
# 5. Uzantıya göre listeleme
# =============================================================================
baslik_yaz "ADIM 5: Uzantıya Göre Listeleme"
OZET_DOSYA="$RAPOR_YOLU/tur_ozeti.txt"
> "$OZET_DOSYA"
for uzanti in jpg pdf txt
do
    SAYI=$(find "$HEDEF_DIZIN" -maxdepth 1 -type f -iname "*.$uzanti" | wc -l)
    echo "$uzanti: $SAYI dosya" | tee -a "$OZET_DOSYA"
done

# =============================================================================
# 6. Koşullu durum değerlendirmesi (if/else)
# =============================================================================
baslik_yaz "ADIM 6: Koşullu Durum Değerlendirmesi"
if [ "$TOPLAM_SAYI" -gt 200 ]; then
    echo "DURUM: DÜZENLEME ÖNERİLİR"
else
    echo "DURUM: NORMAL"
fi

# =============================================================================
# 7. Arşivleme (DÜZELTİLEN KISIM)
# =============================================================================
baslik_yaz "ADIM 7: PDF Dosyalarını Arşivleme"
TARIH=$(date +%Y%m%d)
ARSIV_ADI="pdf_yedek_$TARIH.tar.gz"
PDF_VAR_MI=$(find "$HEDEF_DIZIN" -maxdepth 1 -type f -iname "*.pdf" | wc -l)

if [ "$PDF_VAR_MI" -gt 0 ]; then
    # Güvenli ve hatasız tar arşivleme yöntemi
    find "$HEDEF_DIZIN" -maxdepth 1 -type f -iname "*.pdf" -print0 | tar -czf "$RAPOR_YOLU/$ARSIV_ADI" --null -T - 2>/dev/null
    echo "PDF dosyaları arşivlendi: $ARSIV_ADI"
else
    echo "Arşivlenecek PDF dosyası bulunamadı."
fi

# =============================================================================
# 8. İzin ayarı
# =============================================================================
baslik_yaz "ADIM 8: Arşiv İzin Ayarı"
if [ -f "$RAPOR_YOLU/$ARSIV_ADI" ]; then
    chmod 644 "$RAPOR_YOLU/$ARSIV_ADI"
    echo "Arşiv izni 644 olarak ayarlandı."
else
    echo "Arşiv dosyası oluşmadığı için izin ayarı yapılamadı."
fi

baslik_yaz "ORGANİZASYON TAMAMLANDI" 
bu kodun çalışıp çalışmadığını söyle bana
