# 📧 Clasificación y Envío Automático de Emails - n8n Automation

![n8n version](https://img.shields.io/badge/n8n-1.0%2B-blue)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16-blue)
![Google Sheets](https://img.shields.io/badge/Google%20Sheets-API-green)
![Gmail](https://img.shields.io/badge/Gmail-API-red)
![Schedule](https://img.shields.io/badge/Schedule-Automated-orange)
![License](https://img.shields.io/badge/license-MIT-green)

> Automatización que clasifica contactos por dominio de email, envía campañas promocionales personalizadas y registra el envío en Google Sheets, todo ejecutado automáticamente por scheduling.

![Captura de pantalla del workflow](https://raw.githubusercontent.com/moleculax/clasificaEnvia-mail/main/screen.png)

## 📋 Tabla de Contenidos

- [Descripción General](#-descripción-general)
- [Características](#-características)
- [Arquitectura del Workflow](#-arquitectura-del-workflow)
- [Requisitos Previos](#-requisitos-previos)
- [Instalación y Configuración](#-instalación-y-configuración)
- [Estructura de la Base de Datos](#-estructura-de-la-base-de-datos)
- [Google Sheets](#-google-sheets)
- [Variables de Entorno](#-variables-de-entorno)
- [Personalización](#-personalización)
- [Solución de Problemas](#-solución-de-problemas)

## 🎯 Descripción General

Este workflow automatiza el proceso de envío de emails promocionales a una lista de contactos, clasificándolos automáticamente según su dominio de email.

### Flujo de trabajo:

1. **Schedule Trigger** ejecuta el workflow automáticamente
2. **PostgreSQL** selecciona contactos no enviados (`enviado = 'N'`)
3. **Gmail** envía email promocional de MenuAdmin
4. **Switch Node** clasifica el contacto por dominio:
   - Gmail (`gmail.com`)
   - Outlook (`outlook.com`)
   - Hotmail (`hotmail.com`)
   - Profesionales (otros dominios)
5. **Google Sheets** registra el envío en la hoja correspondiente
6. **PostgreSQL** actualiza el estado a enviado (`enviado = 'E'`)

### Casos de uso

- 📧 Campañas de email marketing segmentadas
- 🎯 Clasificación automática de leads por tipo de email
- 📊 Registro de envíos para auditoría
- 🤖 Automatización de newsletters

## ✨ Características

| Característica | Descripción |
|----------------|-------------|
| **Ejecución automática** | Schedule trigger con intervalo configurable |
| **Clasificación inteligente** | Switch node con detección de dominio |
| **Almacenamiento dual** | PostgreSQL + 4 hojas de Google Sheets |
| **Prevención de duplicados** | Campo `enviado` para tracking |
| **Email promocional** | HTML responsive con CSS embebido |
| **Registro por categoría** | Sheets separadas: Gmail, Outlook, Hotmail, Profesionales |
| **Manejo de pausas** | Wait nodes de 2 segundos entre operaciones |



