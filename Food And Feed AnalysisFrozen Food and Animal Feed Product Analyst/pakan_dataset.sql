select * FROM food_feed ff 
limit 10;

create table food_feed_staging
(like food_feed including all)

insert into food_feed_staging 
select*from food_feed 

select * from food_feed_staging

--check duplcate--

with duplicate_cte as
(
	select*,
	row_number ()
	over
	(
		partition by
		tanggal,
		bulan,
		kuartal,
		kategori,
		nama,
		satuan,
		stok,
		jumlah_terjual,
		biaya_produksi,
		harga_satuan,
		biaya_pengiriman,
		total_penjualan,
		wilayah,
		channel_penjualan
	)as row_num
	from food_feed_staging
)
select * from duplicate_cte
where row_num > 1


--delete duplikat
with duplicate_cte as
(
	select ctid,
	row_number ()
	over
	(
		partition by 
		tanggal,
		bulan,
		kuartal,
		kategori,
		nama,
		satuan,
		stok,
		jumlah_terjual,
		biaya_produksi,
		harga_satuan,
		biaya_pengiriman,
		total_penjualan,
		wilayah,
		channel_penjualan
	)as row_num
	from food_feed_staging
)
delete from food_feed_staging ffs
using duplicate_cte d
where ffs.ctid = d.ctid
and row_num > 1;

--check inkonsistensi huruf--
WITH inkonsisten AS (
    SELECT *,
           CASE 
               WHEN kategori != INITCAP(kategori) THEN 1 
               ELSE 0 
           END AS kategori_error,
           CASE 
               WHEN wilayah != INITCAP(wilayah) THEN 1 
               ELSE 0 
           END AS wilayah_error
    FROM food_feed_staging
)
SELECT id_transaksi, tanggal, nama, 
       kategori, wilayah,
       kategori_error, wilayah_error
FROM inkonsisten
WHERE kategori_error = 1 OR wilayah_error = 1
ORDER BY tanggal;

-- update text --
update food_feed_staging
set kategori= initcap(kategori),
	wilayah = initcap(wilayah)
where kategori != initcap(kategori)
	or  wilayah  != initcap(wilayah) 

select distinct 
	kategori as kategori_lama,
	REPLACE(kategori, 'Petfood', 'Pet Food') AS kategori_produk_baru
FROM food_feed_staging
WHERE kategori
ILIKE '%Petfood%';

--update kata Petfood--
update food_feed_staging
set kategori = initcap(replace(kategori, 'Petfood','Pet Food')) 
where kategori ilike '%Petfood%'
  
  
select distinct bulan 
from food_feed_staging ffs 
  
  
update food_feed_staging 
set bulan = case bulan 
	when	'January'	then 'Januari'
	when	'February'	then 'FebruarI'  
	when	'March'		then 'Maret'  
  	when	'April'		then 'April'
  	when	'May'		then 'Mei'
  	when	'June'		then 'Juni'
  	when	'July'		then 'Juli'
	when	'August'	then 'Agustus'
	when	'September'	then 'September'
	when	'October'	then 'Oktober'
	when	'November'	then 'November'
	when	'December'	then 'Desember'
else bulan	
end	
	
	
	
	
	
	
	
	
	
	
	
	
	
	