<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.agencia.config.Conexion" %>
<%
    String errorLogin = null;
    // Verificar si el usuario está enviando el formulario de acceso
    if ("POST".equalsIgnoreCase(request.getMethod()) && request.getParameter("correo_login") != null) {
        String correoL = request.getParameter("correo_login");
        String contrasenaL = request.getParameter("contrasena_login");
        
        Connection connL = null;
        PreparedStatement pstmtL = null;
        ResultSet rsL = null;
        
        try {
            connL = Conexion.getConnection();
            String sqlL = "SELECT cedula, nombre_completo FROM usuarios WHERE correo = ? AND contrasena = ?";
            pstmtL = connL.prepareStatement(sqlL);
            pstmtL.setString(1, correoL);
            pstmtL.setString(2, contrasenaL);
            rsL = pstmtL.executeQuery();
            
            if (rsL.next()) {
                // Guardar datos en la sesión global
                session.setAttribute("usuario_cedula", rsL.getString("cedula"));
                session.setAttribute("usuario_nombre", rsL.getString("nombre_completo"));
                response.sendRedirect("index.jsp");
                return;
            } else {
                errorLogin = "Correo electrónico o contraseña incorrectos.";
            }
        } catch (Exception e) {
            errorLogin = "Error al conectar con la base de datos: " + e.getMessage();
        } finally {
            if (rsL != null) try { rsL.close(); } catch(Exception e){}
            if (pstmtL != null) try { pstmtL.close(); } catch(Exception e){}
            if (connL != null) try { connL.close(); } catch(Exception e){}
        }
    }
    
    // Obtener nombre si ya inició sesión previamente
    String usuarioNombre = (String) session.getAttribute("usuario_nombre");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Login | Impulsa Tu Marca</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background-color: #0d0221; color: white; margin: 0; }
        
        nav { background: #1a083d; padding: 15px 20px; border-bottom: 2px solid #bc13fe; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; box-shadow: 0 4px 15px rgba(188, 19, 254, 0.2); }
        .nav-links { display: flex; align-items: center; }
        nav img { height: 90px; margin-right: 30px; border-radius: 8px; filter: drop-shadow(0 0 12px #bc13fe); transition: all 0.3s ease; }
        nav img:hover { transform: scale(1.05); filter: drop-shadow(0 0 20px #ff00ff); }
        nav a { color: #bc13fe; margin: 0 15px; text-decoration: none; font-weight: bold; text-transform: uppercase; }
        nav a:hover { color: #ff00ff; text-shadow: 0 0 10px #ff00ff; }
        
        .user-corner { color: #ff00ff; font-weight: bold; text-shadow: 0 0 10px #ff00ff; font-size: 0.95em; }
        .user-corner a { color: #a29bfe; text-decoration: underline; font-size: 0.9em; text-transform: none; margin-left: 10px; }

        .login-container { display: flex; justify-content: center; align-items: center; height: 80vh; }
        .card { background: #1a083d; padding: 40px; border-radius: 15px; border: 2px solid #bc13fe; width: 350px; box-shadow: 0 0 20px rgba(188, 19, 254, 0.5); text-align: center; }

        input { width: 100%; padding: 12px; margin: 10px 0; border-radius: 5px; border: 1px solid #bc13fe; background: #0d0221; color: white; box-sizing: border-box; }
        
        .btn-principal { width: 100%; padding: 12px; background: #bc13fe; color: white; border: none; border-radius: 5px; font-weight: bold; cursor: pointer; margin-top: 10px; transition: 0.3s; }
        .btn-principal:hover { background: #ff00ff; box-shadow: 0 0 15px #ff00ff; }
        
        .btn-registro-link { background: none; color: #a29bfe; border: none; text-decoration: underline; cursor: pointer; margin-top: 15px; }

        .modal { display: none; position: fixed; z-index: 1; left: 0; top: 0; width: 100%; height: 100%; background-color: rgba(0,0,0,0.9); }
        .modal-content { background-color: #1a083d; margin: 5% auto; padding: 30px; border: 2px solid #ff00ff; width: 400px; border-radius: 20px; box-shadow: 0 0 30px #ff00ff; position: relative; }
        .cerrar { color: white; float: right; font-size: 28px; font-weight: bold; cursor: pointer; }
        
        .error-msj { color: #ff4d4d; font-size: 0.85em; display: none; text-align: left; margin-top: -5px; margin-bottom: 10px; }
    </style>
</head>
<body>

    <nav>
        <div class="nav-links">
            <img src="img/logo.png" alt="Logo JorgeSmile">
            <a href="index.jsp">HOME</a>
            <a href="productos.jsp">PRODUCTOS</a>
            <% if (usuarioNombre == null) { %>
                <a href="login.jsp">LOGIN</a>
            <% } %>
        </div>
        <% if (usuarioNombre != null) { %>
            <div class="user-corner">
                👤 Hola, <%= usuarioNombre %> | <a href="logout.jsp">Cerrar Sesión</a>
            </div>
        <% } %>
    </nav>

    <div class="login-container">
        <div class="card">
            <h2 style="color: #bc13fe;">ACCESO</h2>
            
            <% if (errorLogin != null) { %>
                <div style="color: #ff4d4d; margin-bottom: 15px; font-size: 0.9em; text-align: center;">❌ <%= errorLogin %></div>
            <% } %>
            
            <form action="login.jsp" method="POST">
                <input type="email" name="correo_login" placeholder="Correo electrónico" required>
                <input type="password" name="contrasena_login" placeholder="Contraseña" required>
                <button type="submit" class="btn-principal">INGRESAR</button>
            </form>
            <button class="btn-registro-link" onclick="abrirModal()">¿No tienes cuenta? Regístrate aquí</button>
        </div>
    </div>

    <div id="miModal" class="modal">
        <div class="modal-content">
            <span class="cerrar" onclick="cerrarModal()">×</span>
            <h2 style="color: #ff00ff; text-align: center;">NUEVA CUENTA</h2>
            
            <form id="formRegistro" action="registro.jsp" method="POST" onsubmit="return validarEnvio()">
                <input type="text" id="cedula" name="cedula" placeholder="Número de Cédula (10 dígitos)" maxlength="10" oninput="procesarCedula()" required>
                <div id="msjErrorCedula" class="error-msj">❌ Número de cédula inválido</div>
                
                <input type="text" id="provincia" name="provincia" placeholder="Provincia (Automático)" readonly style="background: #2a1154; color: #a29bfe; cursor: not-allowed;" required>
                <input type="text" name="nombre_completo" placeholder="Nombre completo" required>
                <input type="text" name="nombre_negocio" placeholder="Nombre del Negocio" required>
                <input type="email" name="correo" placeholder="Correo electrónico" required>
                <input type="password" name="contrasena" placeholder="Crea tu contraseña" required>
                <button type="submit" id="btnSubmit" class="btn-principal" style="background: #ff00ff;">FINALIZAR REGISTRO</button>
            </form>
        </div>
    </div>

    <script>
        function abrirModal() { document.getElementById("miModal").style.display = "block"; }
        function cerrarModal() { document.getElementById("miModal").style.display = "none"; }
        window.onclick = function(event) {
            var modal = document.getElementById("miModal");
            if (event.target == modal) { modal.style.display = "none"; }
        }

        const provincias = {
            "01": "Azuay", "02": "Bolívar", "03": "Cañar", "04": "Carchi", "05": "Cotopaxi",
            "06": "Chimborazo", "07": "El Oro", "08": "Esmeraldas", "09": "Guayas", "10": "Imbabura",
            "11": "Loja", "12": "Los Ríos", "13": "Manabí", "14": "Morona Santiago", "15": "Napo",
            "16": "Pastaza", "17": "Pichincha", "18": "Tungurahua", "19": "Zamora Chinchipe", "20": "Galápagos",
            "21": "Sucumbíos", "22": "Orellana", "23": "Santo Domingo", "24": "Santa Elena", "30": "Extranjero"
        };
        let cedulaValida = false;

        function procesarCedula() {
            let cedula = document.getElementById("cedula").value;
            let campoProvincia = document.getElementById("provincia");
            let msjError = document.getElementById("msjErrorCedula");

            if (cedula.length === 10 && !isNaN(cedula)) {
                if (validarAlgoritmoEcuador(cedula)) {
                    let codProv = cedula.substring(0, 2);
                    campoProvincia.value = provincias[codProv] || "Desconocida";
                    msjError.style.display = "none";
                    document.getElementById("cedula").style.borderColor = "#bc13fe";
                    cedulaValida = true;
                } else {
                    campoProvincia.value = "";
                    msjError.style.display = "block";
                    document.getElementById("cedula").style.borderColor = "#ff4d4d";
                    cedulaValida = false;
                }
            } else {
                campoProvincia.value = "";
                msjError.style.display = "none";
                document.getElementById("cedula").style.borderColor = "#bc13fe";
                cedulaValida = false;
            }
        }

        function validarAlgoritmoEcuador(cedula) {
            let prov = parseInt(cedula.substring(0, 2), 10);
            if (prov < 1 || (prov > 24 && prov !== 30)) return false;
            
            let tercerDigito = parseInt(cedula.charAt(2), 10);
            if (tercerDigito > 5) return false; 

            let sum = 0;
            for (let i = 0; i < 9; i++) {
                let num = parseInt(cedula.charAt(i), 10);
                if (i % 2 === 0) {
                    num = num * 2;
                    if (num > 9) num -= 9;
                }
                sum += num;
            }
            
            let digitoVerificador = parseInt(cedula.charAt(9), 10);
            let decenaSuperior = Math.ceil(sum / 10) * 10;
            let calculado = decenaSuperior - sum;
            if (calculado === 10) calculado = 0;
            
            return calculado === digitoVerificador;
        }

        function validarEnvio() {
            if (!cedulaValida) {
                alert("Por favor, ingrese un número de cédula válido antes de continuar.");
                return false; 
            }
            return true;
        }
    </script>
</body>
</html>