# 📦 Pedidos y Productos - n8n Automation

![n8n version](https://img.shields.io/badge/n8n-1.0%2B-blue)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16-blue)
![Google Sheets](https://img.shields.io/badge/Google%20Sheets-API-green)
![Gmail](https://img.shields.io/badge/Gmail-API-red)
![Schedule](https://img.shields.io/badge/Schedule-10%20min-orange)
![License](https://img.shields.io/badge/license-MIT-green)

> Automatización que consulta pedidos del día, los clasifica por estado, los registra en Google Sheets y envía notificaciones por email para pedidos enviados o cancelados.

![Captura de pantalla del workflow de pedidos](https://raw.githubusercontent.com/moleculax/estadoPedidos/main/screen.png)

## 📋 Tabla de Contenidos

- [Descripción General](#-descripción-general)
- [Características](#-características)
- [Arquitectura del Workflow](#-arquitectura-del-workflow)
- [Requisitos Previos](#-requisitos-previos)
- [Instalación y Configuración](#-instalación-y-configuración)
- [Estructura de la Base de Datos](#-estructura-de-la-base-de-datos)
- [Google Sheets](#-google-sheets)
- [Notificaciones por Email](#-notificaciones-por-email)
- [Variables de Entorno](#-variables-de-entorno)
- [Personalización](#-personalización)
- [Solución de Problemas](#-solución-de-problemas)

## 🎯 Descripción General

Este workflow automatiza el proceso de gestión de pedidos diarios. Cada 10 minutos:

1. **Consulta pedidos del día** desde PostgreSQL
2. **Clasifica cada pedido** por su estado (pendiente, procesando, enviado, entregado, cancelado)
3. **Registra en Google Sheets** en la hoja correspondiente según el estado
4. **Identifica pedidos no notificados** con estado ENVIADO o CANCELADO
5. **Envía email al cliente** informando el estado actual
6. **Marca como notificado** en la base de datos

### Estados de pedidos

| ID | Estado | Color en Email | Acción |
|----|--------|----------------|--------|
| 1 | pendiente | Amarillo | Solo registro en Sheets |
| 2 | procesando | Azul | Solo registro en Sheets |
| 3 | enviado | Verde | Registro + Email |
| 4 | entregado | Verde claro | Solo registro en Sheets |
| 5 | cancelado | Rojo | Registro + Email |

## ✨ Características

| Característica | Descripción |
|----------------|-------------|
| **Ejecución automática** | Schedule Trigger cada 10 minutos |
| **Clasificación por estado** | Switch node con 5 salidas (pendiente, procesando, enviado, entregado, cancelado) |
| **Almacenamiento por categoría** | 5 hojas de Google Sheets independientes |
| **Notificaciones selectivas** | Solo pedidos ENVIADOS o CANCELADOS reciben email |
| **Prevención de spam** | Tabla `notificaciones` evita emails duplicados |
| **Email profesional** | HTML responsive con diseño moderno |
| **Traqueo de notificaciones** | Estado 'N' (no enviado) / 'E' (enviado) |

## 🏗️ Arquitectura del Workflow

```mermaid
graph TB
    A[Schedule Trigger<br/>Cada 10 min] --> B[PostgreSQL<br/>Pedidos del día]
    A --> C[PostgreSQL<br/>Pedidos sin notificar]
    
    B --> D{Switch<br/>Clasificar por estado}
    
    D -->|id_estado=1| E[Google Sheets<br/>PENDIENTE]
    D -->|id_estado=2| F[Google Sheets<br/>PROCESADOS]
    D -->|id_estado=3| G[Google Sheets<br/>ENVIADO]
    D -->|id_estado=4| H[Google Sheets<br/>ENTREGADOS]
    D -->|id_estado=5| I[Google Sheets<br/>CANCELADOS]
    
    C --> J[Gmail<br/>Enviar notificación]
    J --> K[PostgreSQL<br/>Actualizar notificación]
    
    style A fill:#667eea,color:#fff
    style D fill:#f59e0b,color:#fff
    style J fill:#10b981,color:#fff
