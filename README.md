# Helpdesk Portal — AyudaInfornet (Render + DonDominio)

## Despliegue en Render
1. Sube estos archivos a un repositorio en GitHub.
2. En Render.com → **New + → Web Service** → elige tu repo → selecciona **Docker** (usa el Dockerfile incluido).
3. **Environment**: crea variables copiando de `.env.example`. Asegúrate de:
   - `SESSION_SECRET`: valor largo y único.
   - `COOKIE_SECURE=true` (Render sirve HTTPS).
   - `MAIL_FROM="Helpdesk AyudaInfornet <help@ayudainfornet.com>"`.
   - Rellena `SMTP_*` cuando tengas proveedor (opcional).
4. **Add Disk** (persistencia): añade un disco y móntalo en **/app**.
5. Deploy. Render te mostrará una URL temporal.

## Dominio en DonDominio
1. En Render (tu servicio) → **Settings → Custom Domains** → **Add Custom Domain**: `help.ayudainfornet.com`.
2. Render mostrará un **CNAME target** (p.ej. `yourapp.onrender.com`).
3. Ve a **DonDominio** → DNS de `ayudainfornet.com` → **Añadir registro**:
   - Tipo: **CNAME**
   - Host/Nombre: **help**
   - Destino/Valor: **(el target de Render)**
   - TTL: 300
4. Espera verificación -> Render activará **SSL** automáticamente.
5. Accede a **https://help.ayudainfornet.com**

## Logo
Tu logo se sirve desde `/public/logo.png` y se muestra en la cabecera.

## Usuarios demo
- Admin: `admin@example.com` / `Admin123!`
- Cliente: `client@example.com` / `Client123!`
