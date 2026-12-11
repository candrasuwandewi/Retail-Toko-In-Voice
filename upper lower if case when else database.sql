SELECT namabarang, UPPER (namabarang) kapital, LOWER (namabarang) hkecil, CONCAT ('Produk ',namabarang,' memiliki harga Rp.', hargabarang), LENGTH (namabarang) hjml
FROM stokbarang;

SELECT NOW(), CURDATE(), tgl, DATEDIFF(CURDATE(), tgl), YEAR(tgl), MONTH(tgl), MONTHNAME(tgl), DAY(tgl), DAYNAME(tgl), DATE_FORMAT(tgl,'%d-%m-%y'), DATE_FORMAT(TGL, '%W, %d %M %Y')
FROM invoices;

SELECT namabarang, stok,
IF(stok < 50, 'Lakukan Restok','Stok Aman') keterangan,
CASE
WHEN stok >=50 THEN 'Stok Aman'
ELSE 'Lakukan Restok'
END
FROM stokbarang;

SELECT tgl, penerima, kasir, alamat, tbayar, diskon, (tbayar * 0.11) pajak,
IF(alamat LIKE '%Gianyar%', 10000, 0) diskon_tambahan, (tbayar - IF(alamat LIKE '%Gianyar%', 10000, 0) + (tbayar * 0.11)) total_akhir
FROM invoices;