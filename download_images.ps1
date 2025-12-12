$images = @{
    "pinus_halepensis.jpg"      = "https://upload.wikimedia.org/wikipedia/commons/5/5b/Halep.jpg"
    "quercus_suber.jpg"         = "https://upload.wikimedia.org/wikipedia/commons/c/c2/Quercus_suber.jpg"
    "quercus_coccifera.jpg"     = "https://upload.wikimedia.org/wikipedia/commons/thumb/f/f4/Quercus_coccifera_Bellotas_2010-10-03_DehesaBoyaldePuertollano.jpg/600px-Quercus_coccifera_Bellotas_2010-10-03_DehesaBoyaldePuertollano.jpg"
    "ceratonia_siliqua.jpg"     = "https://upload.wikimedia.org/wikipedia/commons/3/36/Ceratonia_siliqua_MHNT.BOT.2011.3.89.jpg"
    "asparagus_acutifolius.jpg" = "https://upload.wikimedia.org/wikipedia/commons/thumb/8/89/Asparagus_acutifolius_frutos.jpg/600px-Asparagus_acutifolius_frutos.jpg"
    "chamaerops_humilis.jpg"    = "https://upload.wikimedia.org/wikipedia/commons/thumb/3/32/Chamaerops_humilis_%28Zingaro%29015.jpg/600px-Chamaerops_humilis_%28Zingaro%29015.jpg"
    "cistus_monspeliensis.jpg"  = "https://upload.wikimedia.org/wikipedia/commons/thumb/6/65/Cistus_monspeliensis_JG1b.jpg/600px-Cistus_monspeliensis_JG1b.jpg"
    "fraxinus_angustifolia.jpg" = "https://upload.wikimedia.org/wikipedia/commons/thumb/b/b8/Fraxinus_angustifolia_foliage.jpg/600px-Fraxinus_angustifolia_foliage.jpg"
    "lavandula_stoechas.jpg"    = "https://upload.wikimedia.org/wikipedia/commons/thumb/6/6b/Lavandula_stoechas_JPG1a.jpg/600px-Lavandula_stoechas_JPG1a.jpg"
    "myrtus_communis.jpg"       = "https://upload.wikimedia.org/wikipedia/commons/thumb/d/d0/%28MHNT%29_Myrtus_communis_subsp._tarentina.jpg/600px-%28MHNT%29_Myrtus_communis_subsp._tarentina.jpg"
    "olea_europaea.jpg"         = "https://upload.wikimedia.org/wikipedia/commons/1/16/Olea_europaea_-_K%C3%B6hler%E2%80%93s_Medizinal-Pflanzen-229.jpg"
    "pistacia_lentiscus.jpg"    = "https://upload.wikimedia.org/wikipedia/commons/2/24/Pistacia_lentiscus_-_K%C3%B6hler%E2%80%93s_Medizinal-Pflanzen-110.jpg"
    "populus_alba.jpg"          = "https://upload.wikimedia.org/wikipedia/commons/thumb/8/87/Populus_alba_01.jpg/600px-Populus_alba_01.jpg"
    "posidonia_oceanica.jpg"    = "https://upload.wikimedia.org/wikipedia/commons/thumb/5/50/Posidonia_oceanica_%28L%29.jpg/600px-Posidonia_oceanica_%28L%29.jpg"
    "teucrium_fruticans.jpg"    = "https://upload.wikimedia.org/wikipedia/commons/thumb/6/62/%28MHNT%29_Teucrium_fruticans_-_Flowers.jpg/600px-%28MHNT%29_Teucrium_fruticans_-_Flowers.jpg"
    "gambusia_affinis.jpg"      = "https://upload.wikimedia.org/wikipedia/commons/thumb/3/37/Gambusia_affinis_male.jpg/600px-Gambusia_affinis_male.jpg"
    "herpestes_ichneumon.jpg"   = "https://upload.wikimedia.org/wikipedia/commons/thumb/2/29/Egyptian_mongoose_eating_catfish.jpg/600px-Egyptian_mongoose_eating_catfish.jpg"
    "hystrix_cristata.jpg"      = "https://upload.wikimedia.org/wikipedia/commons/thumb/3/37/Westafrikanisches_Stachelschwein.jpg/600px-Westafrikanisches_Stachelschwein.jpg"
    "testudo_graeca.jpg"        = "https://upload.wikimedia.org/wikipedia/commons/thumb/1/14/Testudo_graeca.jpg/600px-Testudo_graeca.jpg"
    "sus_scrofa.jpg"            = "https://upload.wikimedia.org/wikipedia/commons/3/36/Sus_scrofa_piglet.jpg"
    "delphinus_delphis.jpg"     = "https://upload.wikimedia.org/wikipedia/commons/4/43/Delphinus_delphis_with_calf.jpg"
    "genetta_genetta.jpg"       = "https://upload.wikimedia.org/wikipedia/commons/7/77/Genetta_genetta_camera_trap_r%C3%ADo_Sar.jpg"
    "falco_peregrinus.jpg"      = "https://upload.wikimedia.org/wikipedia/commons/b/ba/Falco_peregrinus_MHNT.ZOO.2010.11.102.1.jpg"
    "bubo_bubo.jpg"             = "https://upload.wikimedia.org/wikipedia/commons/e/e0/Bubo_bubo_-_01.jpg"
    "chamaeleo_chamaeleo.jpg"   = "https://upload.wikimedia.org/wikipedia/commons/thumb/1/1c/Chamaeleo_chamaeleon_-_Common_Chameleon_-_Bukalemun.jpg/1280px-Chamaeleo_chamaeleon_-_Common_Chameleon_-_Bukalemun.jpg"
}

$destDir = "C:\Users\DELL\Desktop\png\assets"
if (!(Test-Path -Path $destDir)) { New-Item -ItemType Directory -Path $destDir }

foreach ($img in $images.GetEnumerator()) {
    $outFile = Join-Path -Path $destDir -ChildPath $img.Key
    Write-Host "Downloading $($img.Key)..."
    try {
        Invoke-WebRequest -Uri $img.Value -OutFile $outFile
    }
    catch {
        Write-Host "Failed to download $($img.Key): $_"
    }
}
Write-Host "Done."
