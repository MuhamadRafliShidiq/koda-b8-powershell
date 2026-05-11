$artis = @(
  "Maher Zain"
  "Shela On7"
  "Rizky Febian"
)

$songs = @(@(), @(), @())

$songs[0] = @(
  $artis[0] + " - Baraka Allahu Lakuma"
  $artis[0] + " - Qalbi Fil Madinah"
  $artis[0] + " - Rahmatun Lil 'alamin"
  $artis[0] + " - Ya Nabi"
  $artis[0] + " - Insha Allah"
)

$songs[1] = @(
  $artis[1] + " - Kita"
  $artis[1] + " - Seberapa Pantas"
  $artis[1] + " - Bila Kau Tak Disampingku"
  $artis[1] + " - Hari Bersamanya"
  $artis[1] + " - Dan..."
)

$songs[2] = @(
    $artis[2] + " - Alamak"
    $artis[2] + " - Hingga Tua Bersama"
    $artis[2] + " - Malam Rawan"
    $artis[2] + " - Kesempurnaan Cinta"
    $artis[2] + " - Terlukis Indah"
)

foreach ($artist in $artis) {
    ni -ItemType Directory -Name $artist
}

$currentUser = 0

foreach ($eachSong in $songs) {
    foreach ($songs in $eachSong) {
        $newFile = $songs + ".mp3"
        # echo $newFile
        ni $newFile
        mv $newFile $artis[$currentUser]
    }
    $currentUser++
}

