 Gestión de Tareas - Spring Boot

## 📖 Descripción

Aplicación web desarrollada en Java utilizando **Spring Boot** que permite gestionar una lista de tareas en memoria. El sistema implementa operaciones básicas de tipo CRUD (crear y eliminar), manejo de solicitudes HTTP (GET y POST), validación en servidor y el patrón **Post/Redirect/Get (PRG)**.

Aunque el laboratorio original se basa en Servlets y JSP, esta implementación utiliza una arquitectura moderna basada en **Spring MVC**, manteniendo equivalencia funcional en el flujo de control.

---

## 🏗️ Arquitectura

El proyecto sigue el patrón **Modelo-Vista-Controlador (MVC)**:

* **Modelo:** Representa la entidad `Tarea`
* **Controlador:** Maneja las peticiones HTTP (`TareaController`)
* **Vista:** Renderizada con **Thymeleaf**

Spring Boot utiliza internamente un contenedor **Tomcat embebido**, eliminando la necesidad de configuración manual de servidor.

---

## 📂 Estructura del Proyecto

```
gestion-tareas/
│
├── src/main/java/com/ejemplo/
│   ├── GestionTareasApplication.java
│   ├── controller/
│   │   └── TareaController.java
│   └── model/
│       └── Tarea.java
│
├── src/main/resources/
│   ├── templates/
│   │   └── tareas.html
│   └── application.properties
│
└── pom.xml
```

---


---

## 🚀 Ejecución del Proyecto

### 1. Clonar el repositorio

```
git clone https://github.com/tu-usuario/tu-repositorio.git
cd gestion-tareas
```

### 2. Compilar y ejecutar

```
mvn spring-boot:run
```

### 3. Acceder a la aplicación

Abrir en navegador:

```
http://localhost:8080/tareas
```

---

##  Funcionalidades

* Visualización de tareas (GET)
* Creación de tareas (POST)
* Eliminación de tareas (POST)
* Validación de formulario en servidor
* Implementación del patrón **Post/Redirect/Get (PRG)**

---

##  Validación del Sistema

El sistema cumple con los siguientes criterios:

* La aplicación inicia sin errores
* Se muestran tareas iniciales
* Se pueden agregar nuevas tareas
* No permite títulos vacíos
* Permite eliminar tareas existentes
* Después de enviar formularios, la URL permanece en `/tareas` (PRG)

---

Evidencia de Funcionamiento

<img width="1227" height="860" alt="image" src="https://github.com/user-attachments/assets/9e7c1d61-fab9-493e-a28e-c2511a9898bf" />

<img width="729" height="677" alt="image" src="https://github.com/user-attachments/assets/fdbc768c-6b24-497e-81d2-5e5f08ba2287" />

<img width="742" height="535" alt="image" src="https://github.com/user-attachments/assets/cdac82a2-fd7f-4b82-b9f8-beb7f6c5ec15" />

---

Notas Técnicas

Esta implementación utiliza Spring Boot en lugar de Servlets tradicionales. Internamente, Spring emplea el **DispatcherServlet**, que abstrae el manejo de solicitudes HTTP, cumpliendo el mismo propósito que los Servlets definidos en Jakarta EE.



Control de Versiones

El desarrollo se realizó mediante commits incrementales que reflejan:

* Configuración inicial del proyecto
* Implementación del modelo y controlador
* Integración de la vista
* Validaciones y patrón PRG
* Documentación final




