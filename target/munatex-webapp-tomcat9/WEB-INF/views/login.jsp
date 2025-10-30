<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Login • MUNATEX</title>
  <style>
    *{margin:0;padding:0;box-sizing:border-box;font-family:"Poppins",sans-serif}
    body{
      display:flex;
      flex-direction:column;
      justify-content:center;
      align-items:center;
      min-height:100vh;
      background:#1f293a;
    }

    /* Logo arriba */
.logo-top{
  position:absolute;
  top:20px;         /* pegado arriba */
  display:flex;
  justify-content:center;
  width:100%;
}
.logo-top img{
  height:150px;     /* más grande */
  width:150px;
  border-radius:12px;
  border:3px solid #0ef;
  box-shadow:0 0 20px #0ef,0 0 40px #0ef; /* brillo más notorio si quieres */
}

    .container{
      position:relative;
      width:256px;
      height:256px;
      display:flex;
      justify-content:center;
      align-items:center;
    }

    .container span{
      position:absolute;
      left:0;
      width:32px;
      height:6px;
      background:#2c4766;
      border-radius:8px;
      transform-origin:128px;
      transform: scale(2.2) rotate(calc(var(--i) * (360deg / 50)));
      animation: rotateGlow 2s linear infinite;
      animation-delay: calc(var(--i) * 0.05s);
    }

    @keyframes rotateGlow{
      0%,100%{ background:#2c4766; box-shadow:none; }
      50%{ background:#0ef; box-shadow:0 0 10px #0ef, 0 0 20px #0ef; }
    }

    .login-box{ position:absolute; width:320px; z-index:1; }
    .login-box form{ width:100%; padding:0 30px; }

    h2{
      font-size:1.6em;
      color:#0ef;
      text-align:center;
      margin-bottom:6px;
    }

    .input-box{ position:relative; margin:18px 0; }
    .input-box input{
      width:100%; height:40px;
      background:transparent;
      border:2px solid #2c4766;
      outline:none;
      border-radius:30px;
      color:#fff;
      font-size:.9em;
      padding:0 15px;
      transition:.5s ease;
    }
    .input-box input:focus,
    .input-box input:valid{ border-color:#0ef; }

    .input-box label{
      position:absolute;
      top:50%; left:15px;
      transform:translateY(-50%);
      font-size:.9em; color:#fff;
      pointer-events:none;
      transition:.5s ease;
    }
    .input-box input:focus ~ label,
    .input-box input:valid ~ label{
      top:1px;
      background:#1f293a;
      padding:0 6px;
      color:#0ef;
      font-size:.7em;
    }

    .forgot-pass{ margin:-12px 0 8px; text-align:center; }
    .forgot-pass a{ font-size:.75em; color:#fff; text-decoration:none; }
    .forgot-pass a:hover{ text-decoration:underline; }

    .btn{
      width:100%; height:38px;
      background:#0ef;
      border:none; outline:none;
      border-radius:30px;
      cursor:pointer; font-size:.9em; color:#1f293a; font-weight:600;
    }

    .signup-link{ margin:15px 0 8px; text-align:center; font-size:.85em; }
    .signup-link a{ font-size:.85em; color:#0ef; text-decoration:none; font-weight:600; }
    .signup-link a:hover{ text-decoration:underline; }
  </style>
</head>
<body>

  <!-- Logo encima del halo -->
  <div class="logo-top">
    <img src="<c:url value='/assets/img/brand/logo.png'/>" alt="Logo MUNATEX">
  </div>

  <!-- Halo + login -->
  <div class="container" id="ring">
    <div class="login-box">
      <form method="post" action="<c:url value='/login'/>">
        <h2>Iniciar Sesión</h2>
        <div class="input-box">
          <input type="text" name="email" required>
          <label>Correo electrónico</label>
        </div>
        <div class="input-box">
          <input type="password" name="password" required>
          <label>Contraseña</label>
        </div>
        <div class="forgot-pass"><a href="#">¿Olvidaste tu contraseña?</a></div>
        <button class="btn" type="submit">Ingresar</button>
        <div class="signup-link">¿No tienes cuenta? <a href="#">Regístrate</a></div>
      </form>
    </div>
  </div>

  <script>
    const ring = document.getElementById('ring');
    for(let i=0;i<50;i++){
      const s=document.createElement('span');
      s.style.setProperty('--i', i);
      ring.appendChild(s);
    }
  </script>
</body>
</html>
