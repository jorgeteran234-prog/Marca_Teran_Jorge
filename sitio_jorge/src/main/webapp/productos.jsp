<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String usuarioNombre = (String) session.getAttribute("usuario_nombre");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Catálogo 3D | Impulsa Tu Marca</title>
    <script type="module" src="https://ajax.googleapis.com/ajax/libs/model-viewer/3.4.0/model-viewer.min.js"></script>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background-color: #0d0221; color: white; margin: 0; }
        
        nav { background: #1a083d; padding: 15px 20px; border-bottom: 2px solid #bc13fe; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; position: sticky; top: 0; z-index: 100;}
        .nav-links { display: flex; align-items: center; }
        nav img { height: 90px; margin-right: 30px; border-radius: 8px; filter: drop-shadow(0 0 12px #bc13fe); transition: all 0.3s ease; }
        nav img:hover { transform: scale(1.05); filter: drop-shadow(0 0 20px #ff00ff); }
        nav a { color: #bc13fe; margin: 0 20px; text-decoration: none; font-weight: bold; text-transform: uppercase; }
        nav a:hover { color: #ff00ff; text-shadow: 0 0 10px #ff00ff; }
        
        .user-corner { color: #ff00ff; font-weight: bold; text-shadow: 0 0 10px #ff00ff; font-size: 0.95em; }
        .user-corner a { color: #a29bfe; text-decoration: underline; font-size: 0.9em; text-transform: none; margin-left: 10px; }

        header { padding: 50px 20px; text-align: center; background: linear-gradient(180deg, #1a083d, #0d0221); }
        h1 { font-size: 3em; text-shadow: 0 0 20px #bc13fe; margin-bottom: 10px; color: #fff; }
        p.subtitulo { color: #a29bfe; font-size: 1.2em; margin-bottom: 40px; }

        .container-paquetes { display: flex; justify-content: center; gap: 30px; padding: 20px; flex-wrap: wrap; margin-bottom: 50px; }
        .paquete-card { background: #1a083d; border: 2px solid #bc13fe; border-radius: 20px; padding: 25px; width: 320px; text-align: center; transition: 0.4s ease; box-shadow: 0 5px 15px rgba(188, 19, 254, 0.1); position: relative; display: flex; flex-direction: column; justify-content: space-between; }
        .paquete-card:hover { transform: translateY(-10px); box-shadow: 0 0 30px #bc13fe; border-color: #ff00ff; }
        
        model-viewer.visor-3d-catalogo { width: 100%; height: 250px; background-color: #0d0221; border-radius: 12px; margin: 15px 0; border: 1px solid #bc13fe; box-shadow: inset 0 0 15px rgba(188, 19, 254, 0.2); }

        .paquete-card h3 { color: #ff00ff; font-size: 2em; margin-top: 0; margin-bottom: 5px; }
        .destaque { color: #bc13fe; font-size: 1.2em; font-weight: bold; text-transform: uppercase; margin-top: 0; }
        .precio-tag { color: #00ffcc; font-size: 1.8em; font-weight: bold; margin: 10px 0; text-shadow: 0 0 10px rgba(0, 255, 204, 0.4); }
        
        .paquete-card ul { list-style: none; padding: 0; margin: 10px 0 20px 0; color: #e0e0e0; text-align: left; flex-grow: 1; font-size: 0.95em;}
        .paquete-card li { margin: 12px 0; border-bottom: 1px solid rgba(188, 19, 254, 0.1); padding-bottom: 8px; padding-left: 25px; position: relative; }
        .paquete-card li::before { content: '✔'; color: #ff00ff; position: absolute; left: 0; font-weight: bold; }
        
        .btn-paquete { display: inline-block; padding: 12px 25px; background: #bc13fe; color: white; text-decoration: none; border-radius: 50px; font-weight: bold; transition: 0.3s; width: 70%; margin: 0 auto; text-transform: uppercase; font-size: 0.9em; letter-spacing: 1px;}
        .btn-paquete:hover { background: #ff00ff; box-shadow: 0 0 15px #ff00ff; }
        .etiqueta-popular { position: absolute; top: -15px; left: 50%; transform: translateX(-50%); background: #ff00ff; color: white; padding: 5px 15px; border-radius: 20px; font-weight: bold; font-size: 0.9em; box-shadow: 0 0 10px #ff00ff; z-index: 10;}
    </style>
</head>
<body>
    <nav>
        <div class="nav-links">
            <img src="img/logo.png" alt="Logo JorgeSmile">
            <a href="index.jsp">Home</a>
            <a href="productos.jsp">Productos</a>
            <% if (usuarioNombre == null) { %>
                <a href="login.jsp">Login</a>
            <% } %>
        </div>
        <% if (usuarioNombre != null) { %>
            <div class="user-corner">
                👤 Hola, <%= usuarioNombre %> | <a href="logout.jsp">Cerrar Sesión</a>
            </div>
        <% } %>
    </nav>

    <header>
        <h1>CATÁLOGO DE PRODUCTOS 3D</h1>
        <p class="subtitulo">Usa tu mouse o dedo para girar y explorar el equipo incluido en cada paquete.</p>
    </header>

    <div class="container-paquetes">
        <div class="paquete-card">
            <div>
                <h3>Paquete 1</h3>
                <p class="destaque">SOLO VIDEO</p>
                <div class="precio-tag">$10.00</div>
                <model-viewer src="https://raw.githubusercontent.com/KhronosGroup/glTF-Sample-Assets/main/Models/AntiqueCamera/glTF-Binary/AntiqueCamera.glb" ar camera-controls auto-rotate class="visor-3d-catalogo" shadow-intensity="1"></model-viewer>
            </div>
            <ul>
                <li>Videos publicitarios dinámicos</li>
                <li>Edición profesional para redes</li>
                <li>Formato vertical (Reels / TikTok)</li>
            </ul>
            <% if(usuarioNombre == null) { %>
                <a href="login.jsp" class="btn-paquete">ELEGIR PAQUETE</a>
            <% } else { %>
                <a href="comprar.jsp?paquete=Paquete 1&precio=10.00" class="btn-paquete" style="background:#00ffcc; color:#0d0221;">ADQUIRIR</a>
            <% } %>
        </div>

        <div class="paquete-card">
            <div>
                <h3>Paquete 2</h3>
                <p class="destaque">VIDEO + FOTOGRAFÍA</p>
                <div class="precio-tag">$20.00</div>
                <model-viewer src="img/camara.glb" ar camera-controls auto-rotate class="visor-3d-catalogo" shadow-intensity="1"></model-viewer>
            </div>
            <ul>
                <li>Todo lo del Paquete 1</li>
                <li>Sesión de fotos profesional</li>
                <li>Material listo para post</li>
            </ul>
            <% if(usuarioNombre == null) { %>
                <a href="login.jsp" class="btn-paquete">ELEGIR PAQUETE</a>
            <% } else { %>
                <a href="comprar.jsp?paquete=Paquete 2&precio=20.00" class="btn-paquete" style="background:#00ffcc; color:#0d0221;">ADQUIRIR</a>
            <% } %>
        </div>

        <div class="paquete-card">
            <div class="etiqueta-popular">EL MÁS COMPLETO</div>
            <div>
                <h3>Paquete 3</h3>
                <p class="destaque">VIDEO + FOTO + DRON</p>
                <div class="precio-tag">$30.00</div>
                <%-- Se corrige la ruta "Dron.glb" por "dron.glb" en minúsculas --%>
                <model-viewer src="img/dron.glb" ar camera-controls auto-rotate class="visor-3d-catalogo" shadow-intensity="1"></model-viewer>
            </div>
            <ul>
                <li>Todo lo del Paquete 2</li>
                <li>Tomas con Dron personalizado</li>
                <li>Cobertura total</li>
            </ul>
            <% if(usuarioNombre == null) { %>
                <a href="login.jsp" class="btn-paquete">ELEGIR PAQUETE</a>
            <% } else { %>
                <a href="comprar.jsp?paquete=Paquete 3&precio=30.00" class="btn-paquete" style="background:#00ffcc; color:#0d0221;">ADQUIRIR</a>
            <% } %>
        </div>
    </div>
    
    <footer style="text-align:center; padding:30px; color:#a29bfe; border-top: 1px solid rgba(188, 19, 254, 0.1);">
        © 2026 Impulsa Tu Marca
    </footer>
</body>
</html>