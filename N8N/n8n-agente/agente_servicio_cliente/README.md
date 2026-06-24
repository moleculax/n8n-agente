# 🤖 MenuAdmin - Agente de Servicio al Cliente (n8n)

![n8n version](https://img.shields.io/badge/n8n-1.0%2B-blue)
![Groq](https://img.shields.io/badge/Groq-LLM-purple)
![LangChain](https://img.shields.io/badge/LangChain-Agent-orange)
![License](https://img.shields.io/badge/license-MIT-green)

> Chatbot inteligente para atención al cliente de MenuAdmin, especializado en digitalización de restaurantes. Proporciona respuestas automáticas sobre precios, beneficios, requisitos y más, utilizando Groq LLM.

## 📋 Tabla de Contenidos

- [Descripción General](#-descripción-general)
- [Características](#-características)
- [Arquitectura del Workflow](#-arquitectura-del-workflow)
- [Requisitos Previos](#-requisitos-previos)
- [Instalación y Configuración](#-instalación-y-configuración)
- [Reglas de Respuesta](#-reglas-de-respuesta)
- [Variables de Entorno](#-variables-de-entorno)
- [API Endpoints](#-api-endpoints)
- [Ejemplos de Conversación](#-ejemplos-de-conversación)
- [Solución de Problemas](#-solución-de-problemas)
- [Personalización](#-personalización)

## 🎯 Descripción General

Este workflow implementa un agente de IA conversacional para MenuAdmin, una plataforma de digitalización de restaurantes. El agente:

1. **Recibe mensajes** vía chat webhook
2. **Procesa la consulta** usando un modelo de Groq (Llama 3.3 70B)
3. **Mantiene contexto** mediante memoria de ventana (2 mensajes)
4. **Responde según reglas** predefinidas del negocio
5. **Respeta restricciones** (sin emojis, máximo 250 caracteres)

### Casos de uso

- 💬 Atención al cliente 24/7
- 📝 Resolución de preguntas frecuentes
- 🎯 Calificación de leads
- 🔄 Redirección a páginas de ventas
- 🌐 Soporte multidioma

## ✨ Características

| Característica | Descripción |
|----------------|-------------|
| **Chat en tiempo real** | Interfaz de chat vía webhook |
| **Memoria contextual** | Ventana de 2 mensajes para conversación fluida |
| **Modelo Groq Llama 3.3** | Respuestas rápidas y precisas |
| **Reglas de negocio** | 15+ reglas de respuesta predefinidas |
| **Multidioma** | Responde en el idioma del usuario |
| **Sin emojis** | Respuestas profesionales |
| **Límite de caracteres** | Máximo 250 caracteres por respuesta |
| **Manejo de errores** | Continúa en caso de fallo |

## 🏗️ Arquitectura del Workflow

![Captura de pantalla del agente de servicio al cliente](https://raw.githubusercontent.com/moleculax/agente_servicio_cliente/main/screen.png)

