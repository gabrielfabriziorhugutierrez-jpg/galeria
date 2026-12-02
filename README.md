# 🖼️ Galería de imágenes compartidas

Web estática + 1 función serverless. Todo en capas gratuitas:

| Pieza | Servicio | Uso |
|---|---|---|
| Hosting + API | Vercel (Hobby) | `index.html` + `api/config.js` |
| Base de datos | Supabase Postgres | tabla `images` con RLS |
| Archivos | Supabase Storage | bucket público `images` |
| Login | Supabase Auth | enlace mágico por correo |

## Puesta en marcha

1. **Supabase**: crea un proyecto en https://supabase.com → *SQL Editor* → pega y ejecuta `supabase/schema.sql`.
2. **Supabase > Authentication > URL Configuration**: añade la URL de tu sitio Vercel en *Site URL* y *Redirect URLs*.
3. **GitHub**: sube este contenido a un repositorio nuevo.
4. **Vercel**: *Add New Project* → importa el repo (Framework: *Other*, sin build).
   En *Environment Variables* añade:
   - `SUPABASE_URL` (Project Settings > API > Project URL)
   - `SUPABASE_ANON_KEY` (Project Settings > API > `anon` `public`)
5. Deploy. Listo.

## Notas
- Cualquiera puede ver; solo usuarios con sesión suben, y cada uno borra solo lo suyo (RLS).
- Las imágenes se reducen a 1600 px en WebP en el navegador para cuidar el 1 GB gratuito de Storage.
- Los proyectos gratuitos de Supabase se pausan tras 7 días sin actividad.
- Desarrollo local: `npx vercel dev` con un `.env` basado en `.env.example`.
