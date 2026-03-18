<!DOCTYPE html>
<html>
<head>
    <title>Formulario</title>
</head>
<body>

<h1>Formulario de Contacto</h1>

<form method="POST" action="/resultado">
    @csrf

    <label>Nombre:</label>
    <input type="text" name="nombre"><br><br>

    <label>Teléfono:</label>
    <input type="text" name="telefono"><br><br>

    <label>Dirección:</label>
    <input type="text" name="direccion"><br><br>

    <label>Email:</label>
    <input type="email" name="email"><br><br>

    <label>Estado Civil:</label>
    <input type="text" name="estado_civil"><br><br>

    <button type="submit">Enviar</button>
</form>

</body>
</html>