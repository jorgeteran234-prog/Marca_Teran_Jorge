<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String usuarioNombre = (String) session.getAttribute("usuario_nombre");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Impulsa Tu Marca | Inicio</title>
    <script type="module" src="https://ajax.googleapis.com/ajax/libs/model-viewer/3.4.0/model-viewer.min.js"></script>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background-color: #0d0221; color: white; margin: 0; padding-bottom: 100px; }
        
        nav { background: #1a083d; padding: 15px 20px; border-bottom: 2px solid #bc13fe; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; position: sticky; top: 0; z-index: 100; box-shadow: 0 4px 15px rgba(188, 19, 254, 0.2); }
        .nav-links { display: flex; align-items: center; }
        nav img { height: 90px; margin-right: 30px; border-radius: 8px; filter: drop-shadow(0 0 12px #bc13fe); transition: all 0.3s ease; }
        nav img:hover { transform: scale(1.05); filter: drop-shadow(0 0 20px #ff00ff); }
        nav a { color: #bc13fe; margin: 0 20px; text-decoration: none; font-weight: bold; text-transform: uppercase; letter-spacing: 1px; transition: 0.3s; }
        nav a:hover { color: #ff00ff; text-shadow: 0 0 10px #ff00ff; }
        
        .user-corner { color: #ff00ff; font-weight: bold; text-shadow: 0 0 10px #ff00ff; font-size: 0.95em; }
        .user-corner a { color: #a29bfe; text-decoration: underline; font-size: 0.9em; text-transform: none; margin-left: 10px; }

        header { padding: 80px 20px; text-align: center; background: radial-gradient(circle at center, #1a083d 0%, #0d0221 80%); }
        h1 { font-size: 4em; text-shadow: 0 0 20px #bc13fe, 0 0 40px #ff00ff; margin-bottom: 5px; color: #fff; letter-spacing: 2px; }
        .productora-firma { color: #ff00ff; font-weight: bold; letter-spacing: 3px; font-size: 1.1em; text-transform: uppercase; margin-top: 0; margin-bottom: 20px; text-shadow: 0 0 10px rgba(255, 0, 255, 0.5); }
        .destaque { color: #a29bfe; font-size: 1.4em; font-weight: 300; margin-bottom: 40px; }
        
        .btn-neon-header { display: inline-block; padding: 15px 40px; font-size: 1.2em; font-weight: bold; color: #fff; background: transparent; border: 2px solid #bc13fe; border-radius: 50px; text-decoration: none; text-transform: uppercase; box-shadow: 0 0 15px inset rgba(188, 19, 254, 0.5), 0 0 15px rgba(188, 19, 254, 0.5); transition: all 0.3s ease; }
        .btn-neon-header:hover { background: #bc13fe; box-shadow: 0 0 30px #bc13fe, 0 0 50px #ff00ff; transform: scale(1.05); }

        .features-container { display: flex; justify-content: center; gap: 30px; padding: 50px 20px; flex-wrap: wrap; max-width: 1000px; margin: 0 auto; }
        .feature-box { background: #1a083d; padding: 30px; border-radius: 15px; width: 280px; text-align: center; border-top: 3px solid #bc13fe; transition: 0.3s; box-shadow: 0 5px 15px rgba(0,0,0,0.5); }
        .feature-box:hover { transform: translateY(-10px); border-top-color: #ff00ff; box-shadow: 0 10px 25px rgba(188, 19, 254, 0.2); }
        .feature-icon { font-size: 3em; margin-bottom: 15px; text-shadow: 0 0 15px #bc13fe; }
        .feature-box h3 { color: #ff00ff; margin-top: 0; }
        .feature-box p { color: #ccc; font-size: 0.95em; line-height: 1.5; }

        .ar-container { background: #1a083d; padding: 50px 20px; text-align: center; border-top: 3px solid #bc13fe; margin-top: 40px; position: relative;}
        .ar-container h2 { color: #ff00ff; margin-top: 0; text-shadow: 0 0 10px rgba(255, 0, 255, 0.3); font-size: 2.2em;}
        .ar-container model-viewer { width: 100%; max-width: 600px; height: 400px; margin: 0 auto; border-radius: 15px; border: 2px solid #ff00ff; box-shadow: 0 0 25px rgba(255,0,255,0.2); background-color: #0d0221; }
        .btn-ar-custom { background-color: #bc13fe; color: white; border: none; padding: 12px 24px; border-radius: 50px; font-weight: bold; cursor: pointer; box-shadow: 0 0 15px #bc13fe; transition: 0.3s; position: absolute; bottom: 30px; left: 50%; transform: translateX(-50%); z-index: 10;}
        .btn-ar-custom:hover { background-color: #ff00ff; box-shadow: 0 0 25px #ff00ff; }

        .carousel-container { width: 90%; max-width: 800px; margin: 50px auto; text-align: center; }
        .carousel-container h2 { color: #ff00ff; text-shadow: 0 0 10px rgba(255, 0, 255, 0.3); margin-bottom: 20px; font-size: 2.2em; }
        .carousel-slider { width: 100%; overflow: hidden; border: 3px solid #bc13fe; border-radius: 15px; box-shadow: 0 10px 25px rgba(188, 19, 254, 0.2); }
        .carousel-track { display: flex; width: 300%; animation: slide 12s infinite; }
        .carousel-slide { width: 33.333%; }
        .carousel-slide img { width: 100%; height: auto; display: block; }
        @keyframes slide {
            0%, 25% { transform: translateX(0); }
            33%, 58% { transform: translateX(-33.333%); }
            66%, 91% { transform: translateX(-66.666%); }
            100% { transform: translateX(0); }
        }

        .seccion-mision { background: rgba(26, 8, 61, 0.6); border-left: 5px solid #bc13fe; padding: 50px; max-width: 800px; margin: 40px auto; border-radius: 0 20px 20px 0; box-shadow: 10px 10px 30px rgba(0,0,0,0.5); text-align: left; }
        .seccion-mision h2 { color: #ff00ff; font-size: 2.2em; margin-top: 0; margin-bottom: 20px; text-shadow: 0 0 10px rgba(255, 0, 255, 0.3); }
        .seccion-mision p { color: #e0e0e0; font-size: 1.15em; line-height: 1.7; margin-bottom: 20px; }
        .highlight-text { color: #bc13fe; font-weight: bold; font-size: 1.1em; }

        .redes-container { text-align: center; padding: 40px 20px; margin-bottom: 10px; }
        .redes-container h3 { color: #a29bfe; font-size: 1.5em; margin-bottom: 25px; }
        .btn-red { display: inline-block; padding: 12px 25px; margin: 10px; border-radius: 10px; color: white; text-decoration: none; font-weight: bold; font-size: 1.1em; transition: 0.3s; border: 1px solid; }
        .btn-tiktok { background: #000; border-color: #ff0050; box-shadow: 0 0 15px rgba(255, 0, 80, 0.4); }
        .btn-tiktok:hover { background: #ff0050; box-shadow: 0 0 25px #ff0050; transform: translateY(-5px); }
        .btn-instagram { background: linear-gradient(45deg, #f09433 0%, #e6683c 25%, #dc2743 50%, #cc2366 75%, #bc1888 100%); border-color: #bc1888; box-shadow: 0 0 15px rgba(188, 24, 136, 0.4); }
        .btn-instagram:hover { box-shadow: 0 0 25px #bc1888; transform: translateY(-5px); }
        
        .seccion-contacto { background: #1a083d; padding: 50px 20px; margin-top: 40px; text-align: center; border-top: 3px solid #bc13fe; }
        footer { text-align:center; padding:30px; color:#a29bfe; border-top: 1px solid rgba(188, 19, 254, 0.2); background: #0d0221; }

        /* Estilos de la mascota y su burbuja de diálogo */
        .mascota-flotante { position: fixed; bottom: 20px; right: 20px; width: 220px; height: 220px; z-index: 1000; pointer-events: none; filter: drop-shadow(0 0 15px rgba(188, 19, 254, 0.5)); }
        .mascota-flotante model-viewer { width: 100%; height: 100%; pointer-events: auto; }
        
        .burbuja-texto { 
            position: absolute; 
            top: -20px; 
            left: -40px; 
            background: #bc13fe; 
            color: white; 
            padding: 10px 20px; 
            border-radius: 20px; 
            font-weight: bold; 
            font-size: 0.9em; 
            box-shadow: 0 0 15px #ff00ff; 
            animation: flotarBurbuja 3s infinite ease-in-out;
            pointer-events: auto;
        }
        /* El piquito de la burbuja */
        .burbuja-texto::after {
            content: '';
            position: absolute;
            bottom: -10px;
            right: 30px;
            border-width: 10px 10px 0;
            border-style: solid;
            border-color: #bc13fe transparent transparent transparent;
        }
        @keyframes flotarBurbuja {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-8px); }
        }
    </style>
</head>
<body>

    <nav>
        <div class="nav-links">
            <img src="img/logo.png" alt="Logo JorgeSmile">
            <a href="index.jsp">Home</a>
            <a href="productos.jsp">Productos</a>
            
            <%-- Solo se muestra el LOGIN si no hay sesión iniciada --%>
            <% if (usuarioNombre == null) { %>
                <a href="login.jsp">Login</a>
            <% } %>
        </div>
        
        <%-- Si el usuario inició sesión, mostramos el rincón de perfil --%>
        <% if (usuarioNombre != null) { %>
            <div class="user-corner">
                👤 Hola, <%= usuarioNombre %> | <a href="logout.jsp">Cerrar Sesión</a>
            </div>
        <% } %>
    </nav>

    <header>
        <h1>🚀 IMPULSA TU MARCA</h1>
        <p class="productora-firma">By JorgeSmile Producciones</p>
        <p class="destaque">La vitrina digital que revoluciona tu negocio en la nueva era.</p>
        <a href="productos.jsp" class="btn-neon-header">EXPLORAR PAQUETES 3D</a>
    </header>

    <div class="features-container">
        <div class="feature-box">
            <div class="feature-icon">📸</div>
            <h3>Contenido Auténtico</h3>
            <p>Creamos un ecosistema digital diseñado para atrapar miradas usando la estética moderna que las redes exigen.</p>
        </div>
        <div class="feature-box">
            <div class="feature-icon">📈</div>
            <h3>Conexión Real</h3>
            <p>No solo hacemos publicidad, conectamos tu servicio con clientes potenciales a través de plataformas clave.</p>
        </div>
        <div class="feature-box">
            <div class="feature-icon">🚁</div>
            <h3>Tecnología Pro</h3>
            <p>Edición avanzada, cámaras profesionales y tomas con Dron para que tu negocio destaque por encima de la competencia.</p>
        </div>
    </div>

    <div class="ar-container">
        <h2>Servicios en Realidad Aumentada</h2>
        <p style="color: #ccc; margin-bottom: 30px; max-width: 600px; margin-left: auto; margin-right: auto;">Proyecta en tu habitación el proyector de última generación que utilizamos para exhibiciones visuales de alto impacto.</p>
        <model-viewer src="img/proyector.glb" ar ar-modes="webxr scene-viewer quick-look" camera-controls auto-rotate interaction-prompt="auto" shadow-intensity="1">
            <button slot="ar-button" class="btn-ar-custom">📽️ VER EN MI ESPACIO (AR)</button>
        </model-viewer>
    </div>

    <div class="carousel-container">
        <h2>Nuestros Trabajos</h2>
        <div class="carousel-slider">
            <div class="carousel-track">
                <div class="carousel-slide"><img src="img/p1.webp" alt="Trabajo 1"></div>
                <div class="carousel-slide"><img src="img/p2.jpg" alt="Trabajo 2"></div>
                <div class="carousel-slide"><img src="img/p3.jpg" alt="Trabajo 3"></div>
            </div>
        </div>
    </div>

    <div class="seccion-mision">
        <h2>Hacemos brillar el esfuerzo detrás de tu negocio</h2>
        <p>Sabemos perfectamente que detrás de cada local, marca o proyecto hay madrugadas, mucho esfuerzo y una historia única que merece ser escuchada.</p>
        <p>En el mercado actual, la gente ya no conecta con anuncios aburridos y tradicionales. Buscan <span class="highlight-text">contenido real, dinámico y que transmita confianza.</span> Nuestro equipo se encarga de capturar la verdadera esencia de tu trabajo diario para transformarla en videos y fotografías de alto impacto.</p>
    </div>

    <div class="redes-container">
        <h3>Conoce más de mi trabajo como creador:</h3>
        <a href="https://www.tiktok.com/@jorgesmilee" target="_blank" class="btn-red btn-tiktok">🎵 TikTok: @jorgesmilee</a>
        <a href="https://www.instagram.com/jorge.smile" target="_blank" class="btn-red btn-instagram">📸 Instagram: jorge.smile</a>
    </div>

    <div class="seccion-contacto">
        <h2 style="color: #ff00ff; margin-top: 0;">Información y Contacto</h2>
        <div style="margin: 30px 0;">
            <p style="color: #ccc; font-size: 1.1em;"><strong>Desarrollador:</strong> Jorge Terán</p>
            <a href="https://www.linkedin.com/feed/" target="_blank" class="btn-red" style="background: #0077b5; border-color: #0077b5;">🔗 LinkedIn</a>
        </div>
        <div style="margin-top: 40px;">
            <h3 style="color: #a29bfe; margin-bottom: 20px;">Nuestra Ubicación: Quito, Ecuador</h3>
            <%-- Mapa de Google corregido apuntando a Quito --%>
            <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d255347.02359404246!2d-78.68308453478985!3d-0.18591873132644265!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x91d59a4002422c9f%3A0x44b991e158ef5572!2sQuito%2C%20Ecuador!5e0!3m2!1ses-419!2sus!4v1717200000000!5m2!1ses-419!2sus" width="100%" height="350" style="border: 2px solid #bc13fe; max-width: 800px; border-radius: 15px;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
        </div>
    </div>

    <footer>
        © 2026 JorgeSmile Producciones - Agencia de Creación de Contenido Digital
    </footer>

    <%-- Mascota flotante con burbuja de bienvenida interactiva --%>
    <div class="mascota-flotante">
        <div class="burbuja-texto">
            <% if (usuarioNombre != null) { %>
                ¡Qué bueno verte, <%= usuarioNombre %>! 🚀
            <% } else { %>
                ¡Bienvenido a la agencia! 🚀
            <% } %>
        </div>
        <model-viewer src="https://modelviewer.dev/shared-assets/models/Astronaut.glb" autoplay camera-controls auto-rotate interaction-prompt="none" shadow-intensity="0.5" disable-zoom></model-viewer>
    </div>

</body>
</html>