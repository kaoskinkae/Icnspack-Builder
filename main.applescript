-- Icnspack-Builder, copyright (c) 2020 chris1111, MIT
-- Spanish adaptation by kaoskinkae. See LICENSE.
use AppleScript version "2.4"
use scripting additions
property appletDropImage : "IMGDocumentIcon"
property appletDropName : "Suelta aquí tus imágenes PNG"
property appletSearchName : "Buscar imágenes PNG"
property appletSearchImage : "IMGBadge"
global appletIsQuitting

on open dropped_files
    set totalFiles to count dropped_files
    if totalFiles is 0 then return
    try
        display dialog "Imágenes seleccionadas: " & totalFiles & return & return & "Se crearán los iconos del tema de OpenCore en Resource.zip. Los originales se conservarán." with title "Icnspack-Builder" buttons {"Cancelar", "Continuar"} default button "Continuar" cancel button "Cancelar" with icon note
        set outputDir to choose folder with prompt "Elige la carpeta donde guardar Resource.zip"
        set helperPath to POSIX path of (path to resource "icnspack-Build" in directory "Scripts")
        set cmd to "/bin/bash " & quoted form of helperPath & " " & quoted form of (POSIX path of outputDir)
        repeat with anImage in dropped_files
            set cmd to cmd & " " & quoted form of (POSIX path of anImage)
        end repeat
        set progress total steps to -1
        set progress description to "Optimizando imágenes y creando iconos…"
        set progress additional description to "Imágenes seleccionadas: " & totalFiles
        do shell script cmd
        set progress description to "Iconos creados"
        set progress additional description to ""
        display dialog "Se ha guardado el archivo en:" & return & (POSIX path of outputDir) & "Resource.zip" with title "Icnspack-Builder" buttons {"Aceptar"} default button 1 with icon note
    on error errText number errNumber
        if errNumber is not -128 then display alert "No se ha podido crear Resource.zip" message errText as warning buttons {"Aceptar"} default button 1
    end try
end open
