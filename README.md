# FinanTrack
Aplicación académica de finanzas personales en MXN. React + Vite, CSS responsivo, Lucide, Recharts y Supabase opcional.

## Ejecutar (Windows PowerShell)
Extraer el ZIP a una carpeta nueva. Abrir esa carpeta en VS Code. Ejecutar `npm install` y `npm run dev`. Abrir la URL que indique Vite. Sin variables de entorno se inicia en demostración local con datos ficticios. Los cambios persisten en localStorage, no se sincronizan ni están protegidos por autenticación.

## Activar la nube
1. Crear un proyecto Supabase. En SQL Editor ejecutar supabase.sql una sola vez.
2. Copiar .env.example a .env.local (`Copy-Item .env.example .env.local`). Rellenar VITE_SUPABASE_URL y VITE_SUPABASE_ANON_KEY con URL y clave publicable/anon del proyecto. Nunca usar service_role ni claves secretas en el frontend.
3. Reiniciar Vite. Crear una cuenta y confirmar correo si Supabase lo solicita. Los datos de demostración no se migran automáticamente. Cada cuenta ve sus propios movimientos y presupuestos por RLS.
4. En Supabase Authentication configurar Site URL y Redirect URLs con la URL real de producción y localhost para desarrollo.

## Vercel
Subir el código a GitHub (sin .env.local). Importar el repositorio en Vercel, framework Vite, build `npm run build`, salida `dist`. Agregar las dos variables de entorno si se usa Supabase y desplegar. Sin ellas solo se activa la demostración local. Probar el enlace en una ventana privada.

## Pruebas manuales
- Registrar, editar y borrar ingreso/gasto; verificar saldo del mes y gráfica.
- Cambiar mes y filtrar historial por tipo y texto.
- Crear presupuesto, registrar gasto de la categoría y verificar porcentaje; impedir duplicados.
- Recargar y comprobar persistencia. Probar pantalla móvil y modo oscuro.
- Con Supabase: crear dos cuentas, verificar aislamiento y cierre de sesión, comprobar persistencia desde otro navegador.
- Ejecutar `npm run build` antes de publicar.

La navegación es por estado de React (sin rutas independientes). No incluye conexión bancaria, pagos reales ni asesoría financiera. Usa datos ficticios para la demostración. No se incluye una instancia Supabase ni un despliegue ya creado.
