# Dotfiles de Vim - Ingeniería en Sistemas UAMI

Repositorio centralizado para el control de versiones, actualizaciones y despliegue rápido de la configuración avanzada de Vim. Optimizado para entornos multifichero en Java (APALOO) y servidores remotos como la Raspberry Pi 5.

## Estructura del Sistema de Archivos
```text
~/dotfiles/
└── vim/
    ├── vimrc        # Núcleo de interfaz, utilidades y mapeo seguro de CoC
    ├── plugins.vim  # Gestor aislado de complementos basados en Node.js (LSP)
    ├── manual.txt   # Guía rápida desplegable mediante <SPACE> h
    └── ftplugin/
        └── java.vim # Atajos modulares interactivos de control de flujo y métodos POO
