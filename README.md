# 📸 Reorganizador de Fotos - Bienes Raíces

> Script de PowerShell para reorganizar y renombrar fotos de propiedades inmobiliarias con nomenclatura estándar.

## 🎯 Descripción

Este script automatiza el proceso de reorganización de fotos de propiedades, tomando imágenes de cualquier formato desde una carpeta de entrada y creando copias renombradas con un formato estándar en una carpeta de salida.

## ✨ Características

- 📁 **Organización automática**: Procesa fotos de la carpeta `in` y genera copias en `out`
- 🔢 **Nomenclatura estándar**: Formato `CC-{ID}-{número}`
- 🖼️ **Múltiples formatos**: Soporte para JPG, JPEG, PNG, GIF, BMP, TIFF, WebP
- 🔒 **Operación segura**: No modifica archivos originales (solo crea copias)
- 📋 **Orden preservado**: Mantiene el orden alfabético original
- ✅ **Validación de entrada**: Verifica ID y existencia de carpetas

## 📋 Requisitos

- Windows PowerShell 5.1 o superior
- Permisos de escritura en el directorio de trabajo

## 🚀 Instalación

1. **Clonar o descargar** este repositorio:
   ```bash
   git clone https://github.com/tu-usuario/reorganizador-fotos.git
   ```

2. **Navegar** al directorio:
   ```powershell
   cd reorganizador-fotos
   ```

## 📁 Estructura del Proyecto

```
📦 reorganizador-fotos/
├── 📄 README.md
├── 🔧 reorganizar_fotos.ps1
├── 📁 in/                    # Carpeta de fotos originales
└── 📁 out/                   # Carpeta de fotos procesadas
```

## 🛠️ Uso

### Paso 1: Preparar las fotos
Coloca todas las fotos que deseas procesar en la carpeta `in/`:
```
📁 in/
├── foto1.jpg
├── imagen_casa.png
├── sala_principal.jpeg
└── cocina.jpg
```

### Paso 2: Ejecutar el script
```powershell
.\reorganizar_fotos.ps1
```

### Paso 3: Ingresar información
El script te solicitará:
- **ID de la propiedad**: Ejemplo: `2269`, `ABC123`, `CASA001`

### Paso 4: Confirmar procesamiento
Revisa el preview y confirma con `S` o `Y`.

### Resultado
Las fotos procesadas aparecerán en la carpeta `out/`:
```
📁 out/
├── CC-2269-01.jpg
├── CC-2269-02.png
├── CC-2269-03.jpeg
└── CC-2269-04.jpg
```

## 📋 Ejemplo de Uso

```powershell
PS C:\ruta\al\proyecto> .\reorganizar_fotos.ps1

=== REORGANIZADOR DE FOTOS BIENES RAICES ===
Reorganiza fotos de 'in' a 'out' con formato CC-{ID}-XX

ID seleccionado: 2269
Formato de salida: CC-2269-XX

Fotos encontradas en 'in': 4

PREVIEW DEL PROCESAMIENTO:
cocina.jpg -> CC-2269-01.jpg
foto1.jpg -> CC-2269-02.jpg
imagen_casa.png -> CC-2269-03.png
sala_principal.jpeg -> CC-2269-04.jpeg

¿Proceder con la reorganizacion? (S/N): s

Iniciando reorganizacion...
  Procesado: cocina.jpg -> CC-2269-01.jpg
  Procesado: foto1.jpg -> CC-2269-02.jpg
  Procesado: imagen_casa.png -> CC-2269-03.png
  Procesado: sala_principal.jpeg -> CC-2269-04.jpeg

=== REORGANIZACION COMPLETADA ===
Fotos procesadas: 4
```

## ⚙️ Configuración

### Formatos de imagen soportados
El script detecta automáticamente estos formatos:
- `.jpg` / `.jpeg`
- `.png`
- `.gif`
- `.bmp`
- `.tiff`
- `.webp`

### Reglas de nomenclatura
- **Formato**: `CC-{ID}-{número}{extensión}`
- **ID válido**: Solo números y letras (sin espacios ni caracteres especiales)
- **Numeración**: Secuencial con mínimo 2 dígitos (01, 02, 03...)
- **Extensión**: Se mantiene la original de cada archivo

## 🔧 Personalización

Para modificar el formato de nomenclatura, edita la línea en el script:
```powershell
$nombreFinal = "CC-$propertyId-$nuevoNumero$extension"
```

Ejemplo para cambiar el prefijo:
```powershell
$nombreFinal = "PROP-$propertyId-$nuevoNumero$extension"
```

## ❗ Consideraciones

### ✅ Ventajas
- **Seguro**: No modifica archivos originales
- **Rápido**: Procesamiento eficiente
- **Flexible**: Acepta múltiples formatos
- **Ordenado**: Nomenclatura consistente

### ⚠️ Limitaciones
- Solo funciona en Windows (PowerShell)
- Requiere permisos de escritura
- Procesa archivos en orden alfabético

## 🐛 Solución de Problemas

### Error: "No se encuentra la carpeta 'in'"
**Solución**: Crea la carpeta `in` y coloca las fotos ahí.

### Error: "No se encontraron fotos"
**Solución**: Verifica que las fotos tengan extensiones válidas.

### Error de permisos
**Solución**: Ejecuta PowerShell como administrador.

## 📄 Licencia

Este proyecto está bajo la Licencia MIT. Ver el archivo `LICENSE` para más detalles.

## 🤝 Contribución

Las contribuciones son bienvenidas:

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## 👨‍💻 Autor

**Tu Nombre** - [@tu-usuario](https://github.com/tu-usuario)

---

⭐ **¡Dale una estrella al proyecto si te fue útil!**