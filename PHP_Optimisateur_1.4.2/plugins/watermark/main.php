<?php
/***************************************\
|            PHP OPTIMISATEUR           |
|          Plugin Watermark 1.1         |
\***************************************/

## Replace le texte de copyright par une image
## Dépend des valeurs de $CONF['copyONhd'], $CONF['copyONnormal'] et $CONF['copyPOS']

$WM_waterfile = $CONF['Plugins']['watermark']['waterFILE'];   // Fichier à incruster
$WM_wateralpha = $CONF['Plugins']['watermark']['waterALPHA']; // Opacité

if (file_exists($WM_waterfile)) {
  if ($CONF['copyONhd']) {
    $CONF['copyHD'] = '-wmfile "'.$WM_waterfile.'" -wmflag '.$CONF['copyPOS'].' -wmpos 0 0 -wmopacity '.$WM_wateralpha.'';
  }
  
  if ($CONF['copyONnormal']) {
    $CONF['copyNormal'] = '-wmfile "'.$WM_waterfile.'" -wmflag '.$CONF['copyPOS'].' -wmpos 0 0 -wmopacity '.$WM_wateralpha.'';
  }
}
?>