Rafli Aditya Shaista
2206083306

Fitur infinite jump:
Fitur ini dapat ditambahkan dengan meng-adjust fungsi lompat, dengan merubah statemen if is_on_floor() menjadi selalu false atau ==false yang menunjukkan bahwa player berada di udara, dan memungkinkan player untuk menekan atas untuk melompat di udara.

Fitur fastfall:
Fitur ini dapat dibilang merupakan kebalikan dari fitur lompat, dengan manipulasi arah kecepatan vertikal dari player ke arah bawah ketika pemain berada di udara menekan input bawah.

Sebelumnya, beberapa sprite yang menunjukkan avatar pemain melakukan beberapa aksi, seperti lompat, jongkok, dan berjalan didefinisikan. Ini dilakukan dengan membuat lebih dari satu Sprite2D pada scene Player, yang dimapping kepada beberapa variabel di script. Lalu, variabel tersebut akan digunakan dalam penampilan beberapa state sprite pada berbagai aktivitas, namun dengan semua sprite diatur visible = false pada awal kecuali sprite berdiri.

Fitur crouch/crawl:
Dengan adanya sprite jongkok yang sudah didefinisikan, maka digunakan spritenya ketika player menekan tombol bawah, dengan menghilangkan sprite berdiri dan memunculkan sprite jongkok. Lalu, ketika player ada pada state ini, ada conditional di fungsi bergerak yang mendeteksi jika tombol kebawah ditekan, yang akan mengurangi kecepatan berjalan ketika command berjalan ditekan.

Fitur berubah hadapan/change facing:
Dengan sudah didefiniskannya sprite-sprite, maka sprite dapat di-flip arah hadapannya ke arah input. Maka, disini digunakan .flip_h=true ketika ingin membalik arah sprite, true ketika sprite merubah hadapan misalnya ke kiri dan flip_h=false ketika sprite tidak ingin dibalik/menghadap arah aslinya ketika ke kanan.