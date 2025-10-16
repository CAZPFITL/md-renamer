# Script para reorganizar fotos de la carpeta 'in' a la carpeta 'out' con formato CC-{ID}-XX
# Toma las fotos de 'in' en el orden que esten y crea copias en 'out' renombradas

Write-Host "=== REORGANIZADOR DE FOTOS BIENES RAICES ===" -ForegroundColor Green
Write-Host "Reorganiza fotos de 'in' a 'out' con formato CC-{ID}-XX" -ForegroundColor Yellow
Write-Host ""

# Verificar que existan las carpetas in y out
$carpetaIn = ".\in"
$carpetaOut = ".\out"

if (-not (Test-Path $carpetaIn)) {
    Write-Host "ERROR: No se encuentra la carpeta 'in'" -ForegroundColor Red
    Write-Host "Crea la carpeta 'in' y coloca las fotos alli" -ForegroundColor Yellow
    exit
}

if (-not (Test-Path $carpetaOut)) {
    Write-Host "Creando carpeta 'out'..." -ForegroundColor Yellow
    New-Item -ItemType Directory -Path $carpetaOut -Force
}

# Solicitar el ID de la propiedad
do {
    $propertyId = Read-Host "Ingresa el ID de la propiedad (ejemplo: 2269, 1234, 5678)"
    
    if ([string]::IsNullOrWhiteSpace($propertyId)) {
        Write-Host "Por favor ingresa un ID valido" -ForegroundColor Red
        continue
    }
    
    # Verificar que el ID solo contenga numeros y/o letras (sin espacios ni caracteres especiales)
    if ($propertyId -notmatch '^[A-Za-z0-9]+$') {
        Write-Host "El ID solo puede contener numeros y letras (sin espacios ni caracteres especiales)" -ForegroundColor Red
        continue
    }
    
    break
    
} while ($true)

Write-Host "ID seleccionado: $propertyId" -ForegroundColor Green
Write-Host "Formato de salida: CC-$propertyId-XX" -ForegroundColor Cyan
Write-Host ""

# Buscar todas las fotos en la carpeta 'in' (cualquier extension de imagen)
$fotos = Get-ChildItem -Path $carpetaIn -Filter "*.*" | Where-Object { 
    $_.Extension -match '\.(jpg|jpeg|png|gif|bmp|tiff|webp)$' 
} | Sort-Object Name

if ($fotos.Count -eq 0) {
    Write-Host "No se encontraron fotos en la carpeta 'in'" -ForegroundColor Red
    Write-Host "Coloca las fotos en la carpeta 'in' y ejecuta el script nuevamente" -ForegroundColor Yellow
    exit
}

Write-Host "Fotos encontradas en 'in': $($fotos.Count)" -ForegroundColor Green
Write-Host ""

# Mostrar lista de fotos que se procesaran
Write-Host "PREVIEW DEL PROCESAMIENTO:" -ForegroundColor Yellow
for ($i = 0; $i -lt $fotos.Count; $i++) {
    $nuevoNumero = "{0:D2}" -f ($i + 1)
    $extension = $fotos[$i].Extension
    $nuevoNombre = "CC-$propertyId-$nuevoNumero$extension"
    Write-Host "$($fotos[$i].Name) -> $nuevoNombre" -ForegroundColor White
}

Write-Host ""
$confirmar = Read-Host "¿Proceder con la reorganizacion? (S/N)"

if ($confirmar -eq "S" -or $confirmar -eq "s" -or $confirmar -eq "Y" -or $confirmar -eq "y") {
    
    Write-Host "`nIniciando reorganizacion..." -ForegroundColor Green
    
    $procesadas = 0
    $errores = 0
    
    # Procesar cada foto y crear copia en 'out' con nuevo nombre
    for ($i = 0; $i -lt $fotos.Count; $i++) {
        $archivoOriginal = $fotos[$i].FullName
        $extension = $fotos[$i].Extension
        $nuevoNumero = "{0:D2}" -f ($i + 1)
        $nombreFinal = "CC-$propertyId-$nuevoNumero$extension"
        $rutaDestino = Join-Path $carpetaOut $nombreFinal
        
        try {
            Copy-Item -Path $archivoOriginal -Destination $rutaDestino -ErrorAction Stop
            Write-Host "  Procesado: $($fotos[$i].Name) -> $nombreFinal" -ForegroundColor Green
            $procesadas++
        } catch {
            Write-Host "  ERROR procesando $($fotos[$i].Name): $($_.Exception.Message)" -ForegroundColor Red
            $errores++
        }
    }
    
    Write-Host "`n=== REORGANIZACION COMPLETADA ===" -ForegroundColor Green
    Write-Host "Fotos procesadas: $procesadas" -ForegroundColor Green
    if ($errores -gt 0) {
        Write-Host "Errores encontrados: $errores" -ForegroundColor Red
    }
    Write-Host "Las fotos han sido copiadas a 'out' con formato CC-$propertyId-XX" -ForegroundColor Green
    
    # Mostrar resultado final
    Write-Host "`nARCHIVOS EN CARPETA 'OUT':" -ForegroundColor Cyan
    $archivosFinales = Get-ChildItem -Path $carpetaOut -Filter "CC-$propertyId-*" | Sort-Object Name
    foreach ($archivo in $archivosFinales) {
        Write-Host "  $($archivo.Name)" -ForegroundColor White
    }
    
} else {
    Write-Host "`nReorganizacion cancelada." -ForegroundColor Yellow
}

Write-Host "`nPresiona Enter para salir..."
Read-Host
