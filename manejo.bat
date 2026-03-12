@echo off
chcp 65001>nul
Title sistema de gestion de directorio
color b

:inicio
cls
SET var=0
echo ===============================
echo ===                         ===
echo ===   MENU DE DIRECTORIOS   ===
echo ===                         ===
echo ===============================
echo.
echo 1. Crear un directorio
echo 2. Cambiarse de directorio
echo 3. Borrar directorio
echo 4. Mostrar direcorios
echo 5. Mover directorio
echo 6. Abrir un archivo
echo 7. mostrar un arbol
echo 8. lista de estructuras de directorios
echo 9. salir
echo.
echo.
echo hoy es:
date /t
echo.
echo la hora actual es:
time /t
echo.

set /p var="selecione una opcion (1/7): "

if %var%==0 goto inicio
if %var%==1 goto crear
if %var%==2 goto cambiar
if %var%==3 goto preBorrar
if %var%==4 goto mostrar
if %var%==5 goto mover
if %var%==6 goto iniciar
if %var%==7 goto arbol
if %var%==8 goto estructuras
if %var%==9 goto salir
::validar que el numero no sea mayor a 9
if %var% gtr 9 goto incorrecto
::validar que el numero no sea menor a 0
if %var% lss 0 goto incorrecto

:crear
cls
echo ===  Crear un directorio  ===
echo.
echo Usted esta en: 
chdir
echo Ingrese * para ir a inicio en cualquier momento
echo.
SET /p name="Ingrese el nombre de el directorio: "
if "%name%"=="*" goto inicio
mkdir %name% 2>nul
if %errorlevel% equ 0 (
echo carpeta "%name%" creada con exito.
) else (
cls
echo Error: El nombre contiene caracteres invalidos o ya existe intente nuevamente
pause
goto crear
)
pause
goto inicio


:: inicio cambio
:cambiar
cls
echo ===  Cambiar de directorio  ===
echo.
echo usted esta en: 
chdir
echo Ingrese * para ir a inicio en cualquier momento
echo. 
echo 1: devolverse un directorio
echo 2: ingresar en otro de la carpeta actual
echo 3: ir al raiz

::validar que opcion quiere el usuario
set /p chos="Seleccione una opcion (1/3)"
if %chos% == 1 goto devolver
if %chos% == 2 goto entrar
if %chos% == 3 goto raiz
if %chos% == * goto inicio
::validar que la opcion no sea mayor a 3
if %chos% gtr 3 (
    cls
    echo "Opcion no valida"
    pause
    goto cambiar
)
::validar que la opcion no sea menor a 1
if "%chos%" lss 1 (
    cls
    echo "Opcion no valida"
    pause
    goto cambiar
)

::finalizo validar opciones
::inicio opciones

:devolver
cls
echo ===  Volver un directorio  ===
echo.
echo usted estaba en: 
chdir
echo.
cd..
echo ahora usted esta en:
chdir
echo.
pause
goto cambiar

:entrar
cls
echo ===  Entrar en un directorio  ===
echo.
echo usted esta en: 
chdir
echo Ingrese * para ir a inicio en cualquier momento
echo. 
SET /p chan="Ingrese la carpeta a la que desea acceder: "
if "%chan%"=="*" goto inicio
cd %chan%
if %errorlevel% equ 0 (
    cls
    echo Listo ya estas en "%chan%" 
) else (
cls
echo Error: El nombre contiene caracteres invalidos o no esta en este directorio
pause
goto entrar
)
pause
goto cambiar

:raiz
cls
echo ===  Volver al directorio Raiz ===
echo.
echo usted estaba en: 
chdir
cd/
echo.
echo Ahora usted esta en: 
chdir
echo.
pause
goto cambiar

::finalizo cambio

::inicio borrar

:preBorrar
cls 
echo ===  Borrar directorios  ===
echo. 
echo usted esta en: 
chdir
echo Ingrese * para ir a inicio en cualquier momento
echo. 
echo 1.borrar directorios
echo 2.borrar todo en el directorio actual.

::validar que opcion quiere el usuario
SET /P prebor="Seleccione una opcion (1/2)"
if "%prebor%" == * goto inicio
if %prebor% == 1 goto Borrar
if %prebor% == 2 goto borrartodo
if %prebor% gtr 2 (
    cls
    echo "Opcion no valida"
    pause
    goto preBorrar
)
if "%prebor %" lss 1 (
    cls
    echo "Opcion no valida"
    pause
    goto preBorrar
)

:Borrar
cls
echo ===  Borrar directorio  ===
echo.
echo usted esta en: 
chdir
echo Ingrese * para ir a inicio en cualquier momento
echo. 
SET /P elim="Ingrese el nombre de el directorio a eliminar: "
if "%elim%" == "*" goto inicio 
Rd /s %elim%
if %errorlevel% equ 0 (
    cls
    ::borrado exitoso
    echo Listo ya eliminaste "%elim%"
    echo.
    pause
    goto borrar
) else (
    cls
    ::error
    echo Error: El nombre contiene caracteres invalidos o no esta en este directorio
    echo intente nuevamente
    echo.
    pause
    goto borrar
)
pause
goto inicio

:borrarTodo
cls
echo ===  Borrar todo ===
echo.

:: validar que el usuario quiera borrar todo
SET /P seguridad="Esta seguro? S/N...: "
if %seguridad%=="s"(
    cls
    :: borrar todo
    rd *
    echo Eliminado correctamente
)

::Finalizo borrar

:Mostrar
cls
::mostrar directorios
echo ===  Mostrar directorios  ===
echo.
echo esta es la lista de directorios:
echo.
dir /B
pause
goto inicio

:Mover
cls
::mover directorios
echo ===  Mover un directorio  ===
echo.
echo directorio actual: 
chdir
echo Ingrese * para ir a inicio en cualquier momento
echo.
echo ingrese el nombre del directorio que desea mover
SET /P move="Nombre del directorio a mover: "
if "%move%" == "*" goto inicio
echo ingrese el destino al que desea mover el directorio
SET /P dest="Destino: "
if "%dest%" == "*" goto inicio
move %move% %dest%
if %errorlevel% equ 0 (
    cls
    echo Listo ya moviste "%move%" a "%dest%"
) else (
    cls
    echo Error: El nombre contiene caracteres invalidos o no esta en este directorio
    echo intente nuevamente
)
pause
goto inicio

:Iniciar
cls
::abrir un archivo
echo ===  Abrir un archivo===
SET /P init="ingrese el nombre de el archivo a abrir: "
start %init%
pause
goto inicio

:Arbol
cls
echo ===  Mostrar un arbol  ===
echo.
echo Ingrese * para ir a inicio en cualquier momento
Set /P arbol="Ingrese el nombre del directorio del que desea ver el arbol: "
if "%arbol%" == "*" goto inicio
echo esta es la estructura de directorios:
tree /F %arbol%
pause
goto inicio

:Estructuras
cls
echo ===  Estructuras de directorios  ===
echo.
echo Ingrese * para ir a inicio en cualquier momento
echo.
echo 1. Estructura web estandar HTML
echo 2. Estructura para Proyectos Frontend Modernos
echo 3. Estructura "Full Stack" Simple
set /P estruc="Seleccione una opcion (1/3): "
if %estruc% == * goto inicio
if %estruc% == 1 goto estructura1
if %estruc% == 2 goto estructura2
if %estruc% == 3 goto estructura3
if %estruc% gtr 3 (
    cls
    echo "Opcion no valida"
    pause
    goto estructuras
) 
if %estruc% lss 1 (
    cls
    echo "Opcion no valida"
    pause
    goto estructuras
)
goto inicio

:estructura1
cls
echo ===  Estructura web estandar HTML  ===
echo.
echo ingrese el nombre de su proyecto web estandar HTML
echo Ingrese * para ir a inicio en cualquier momento
SET /P name="Nombre del proyecto: "
if "%name%" == "*" goto inicio
mkdir %name% && cd %name% && mkdir css js img && type nul > index.html && type nul > css\style.css && type nul > js\main.js && cd..
if %errorlevel% equ 0 (
    cls
    echo Estructura creada con exito.
) else (
    cls
    echo Error: El nombre contiene caracteres invalidos o ya existe intente nuevamente
)
pause
goto estructuras

:estructura2
cls
echo ===  Estructura para Proyectos Frontend Modernos  ===
echo.
echo ingrese el nombre de su proyecto frontend moderno
echo Ingrese * para ir a inicio en cualquier momento
SET /P name="Nombre del proyecto: "
if "%name%" == "*" goto inicio
mkdir %name% && cd %name% && mkdir src\assets src\components src\utils && type nul > src\index.js && type nul > .gitignore && type nul > README.md && cd..
if %errorlevel% equ 0 (
    cls
    echo Estructura creada con exito.
) else (
    cls
    echo Error: El nombre contiene caracteres invalidos o ya existe intente nuevamente
)
pause
goto estructuras

:estructura3
cls
echo ===  Estructura para Proyectos Backend con Node.js  ===
echo.
echo ingrese el nombre de su proyecto backend con node.js
echo Ingrese * para ir a inicio en cualquier momento
SET /P name="Nombre del proyecto: "
if "%name%" == "*" goto inicio
mkdir %name% && cd %name% && mkdir client server docs && type nul > .env && type nul > server\app.js && type nul > client\index.html && cd..
if %errorlevel% equ 0 (
    cls
    echo Estructura creada con exito.
) else (
    cls
    echo Error: El nombre contiene caracteres invalidos o ya existe intente nuevamente
)
pause
goto estructuras

:Salir
cls
echo Gracias por utilizar
timeout 2 > nul
exit

:Incorrecto
cls
echo valor ingresado incorrecto porfavor dijite otro en el rango de 0 a 7
pause
goto Inicio