// Función serverless (plan gratuito de Vercel): expone solo la URL y la clave ANON (pública).
// Nunca pongas aquí la service_role key.
export default function handler(req, res) {
  res.setHeader("Cache-Control", "s-maxage=300");
  res.status(200).json({
    url: process.env.SUPABASE_URL,
    anonKey: process.env.SUPABASE_ANON_KEY,
  });
}
