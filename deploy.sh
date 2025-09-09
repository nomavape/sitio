#!/bin/bash

# Script para subir el proyecto a GitHub y conectar con Vercel

echo "🚀 Preparando proyecto NøMA para GitHub..."

# Inicializar git si no existe
if [ ! -d ".git" ]; then
    echo "📦 Inicializando repositorio Git..."
    git init
fi

# Agregar archivos
echo "📁 Agregando archivos al repositorio..."
git add .

# Commit
echo "💾 Haciendo commit..."
git commit -m "🎯 NøMA Landing Page - Lista para producción

✨ Características:
- Landing page completa con estética NøMA
- Contador regresivo hasta 01 de Octubre 2025
- Karaoke Winamp con letra sincronizada
- Juego interactivo en popup
- Chat IA con OpenAI Assistant
- Efectos de humo interactivos
- Scrollytelling narrativo
- Responsive design con Tailwind CSS

🎮 Juego: Despertar personas con NøMA
🤖 Chat: Asistente IA integrado
🎵 Audio: Karaoke sincronizado
📱 Mobile: Completamente responsive

🚀 Listo para Vercel + Supabase"

# Agregar remote si no existe
if ! git remote get-url origin > /dev/null 2>&1; then
    echo "🔗 Agregando remote de GitHub..."
    git remote add origin git@github.com:nomavape/sitio.git
fi

# Push a GitHub
echo "⬆️ Subiendo a GitHub..."
git branch -M main
git push -u origin main

echo "✅ ¡Proyecto subido a GitHub exitosamente!"
echo ""
echo "🔗 Repositorio: https://github.com/nomavape/sitio.git"
echo ""
echo "📋 Próximos pasos para Vercel:"
echo "1. Ve a https://vercel.com"
echo "2. Conecta tu cuenta de GitHub"
echo "3. Importa el repositorio 'nomavape/sitio'"
echo "4. Configura las variables de entorno:"
echo "   - OPENAI_API_KEY: tu_clave_de_openai"
echo "5. Deploy automático ✨"
echo ""
echo "🎯 ¡El sitio estará listo en minutos!"
