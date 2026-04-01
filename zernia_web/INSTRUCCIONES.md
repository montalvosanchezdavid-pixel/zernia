# 🏰 Zernia — Guía de configuración del sistema de usuarios

## Archivos nuevos
- `login.html`     → Registro e inicio de sesión
- `portal.html`    → Portal del ciudadano (perfil, noticias, personaje)
- `admin.html`     → Panel de administración (admin + moderadores)
- `supabase.js`    → Configuración de Supabase (edita aquí tus claves)
- `SUPABASE_SETUP.sql` → SQL para crear la base de datos

---

## Paso 1 — Crear cuenta en Supabase (gratis)
1. Ve a https://supabase.com y crea una cuenta
2. Crea un nuevo proyecto (elige nombre y contraseña de BD)
3. Espera ~2 minutos a que se inicialice

## Paso 2 — Obtener las claves
1. En tu proyecto Supabase → **Settings → API**
2. Copia:
   - **Project URL** → esto es `SUPABASE_URL`
   - **anon public key** → esto es `SUPABASE_ANON`
3. Abre `supabase.js` y reemplaza:
   ```
   const SUPABASE_URL  = 'TU_SUPABASE_URL_AQUI';
   const SUPABASE_ANON = 'TU_SUPABASE_ANON_KEY_AQUI';
   ```

## Paso 3 — Crear la base de datos
1. En Supabase → **SQL Editor → New Query**
2. Pega todo el contenido de `SUPABASE_SETUP.sql`
3. Pulsa **Run**

## Paso 4 — Crear tu cuenta de Developer
1. Abre `login.html` con Live Server
2. Regístrate con tu email real
3. Ve a Supabase → **Table Editor → profiles**
4. Encuentra tu fila y cambia manualmente:
   - `rango` → `developer`
   - `estado` → `aceptado`
5. Ahora al iniciar sesión entrarás directamente al **panel de admin**

## Paso 5 — Enlazar desde index.html
En `index.html`, el botón "Zona Jugadores" ya lleva a `login.html`.
Si quieres añadir el enlace manualmente en algún sitio:
```html
<a href="login.html">Acceder al portal</a>
```

---

## Rangos del sistema
| Rango | Acceso |
|-------|--------|
| `ciudadano` | Portal personal, perfil, noticias |
| `moderador` | Portal + Panel admin (ver/editar usuarios, aceptar/denegar solicitudes) |
| `developer` | Todo lo anterior + eliminar usuarios + gestionar moderadores |

## Rol descriptivo
El campo `rol_descripcion` es texto libre que admin/mod asignan desde el panel.
Ejemplos: *"Presidente"*, *"Ministro de Economía"*, *"Embajador en Lumeria"*, *"Guardia Real"*

---

## Flujo de un nuevo usuario
1. Entra a `login.html` → pestaña "Registrarse"
2. Rellena email, contraseña, Hobba, región y fecha de nacimiento
3. Su estado queda en **pendiente**
4. Admin/Mod ve la solicitud en el panel → Acepta o Deniega
5. Si aceptado → el usuario puede iniciar sesión y accede al portal
