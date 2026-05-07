# 🛒 Tienda Online - Full Stack

Una aplicación web completa de tienda online desarrollada con **React** en el frontend y **Spring Boot** en el backend. Este proyecto integra un sistema de gestión de productos, carrito de compras y autenticación de usuarios.

---

## 📋 Tabla de Contenidos

- [Características](#características)
- [Tecnologías](#tecnologías)
- [Requisitos Previos](#requisitos-previos)
- [Instalación](#instalación)
- [Configuración](#configuración)
- [Uso](#uso)
- [Estructura del Proyecto](#estructura-del-proyecto)
- [API Endpoints](#api-endpoints)
- [Componentes React](#componentes-react)
- [Base de Datos](#base-de-datos)
- [Autenticación](#autenticación)
- [Contribución](#contribución)
- [Licencia](#licencia)

---

## ✨ Características

### Frontend (React)
- ✅ Interfaz de usuario responsiva y moderna
- ✅ Catálogo de productos dinámico
- ✅ Carrito de compras persistente
- ✅ Sistema de filtros y búsqueda
- ✅ Gestión de cuenta de usuario
- ✅ Historial de compras
- ✅ Integración con API REST

### Backend (Spring Boot)
- ✅ API RESTful completa
- ✅ Autenticación con JWT
- ✅ Gestión de productos
- ✅ Procesamiento de órdenes
- ✅ Validación de datos
- ✅ Manejo de excepciones
- ✅ Seguridad con Spring Security

---

## 🛠️ Tecnologías

### Frontend
| Tecnología | Versión | Descripción |
|-----------|---------|------------|
| React | 18.x | Librería para construir UI |
| React Router | 6.x | Enrutamiento en la aplicación |
| Axios | 1.x | Cliente HTTP |
| Redux | 4.x | Gestión de estado |
| CSS3 / Bootstrap | 5.x | Estilos y componentes |
| Vite | 4.x | Build tool |

### Backend
| Tecnología | Versión | Descripción |
|-----------|---------|------------|
| Spring Boot | 3.x | Framework principal |
| Spring Security | 6.x | Autenticación y autorización |
| Spring Data JPA | 3.x | Acceso a datos |
| MySQL / PostgreSQL | 8.x | Base de datos |
| JWT | - | Token de autenticación |
| Lombok | - | Reducir código boilerplate |
| Maven | 3.x | Gestor de dependencias |

---

## 📦 Requisitos Previos

Antes de comenzar, asegúrate de tener instalado:

- **Node.js** (v16 o superior)
- **npm** o **yarn**
- **Java JDK** (v17 o superior)
- **Maven** (v3.8 o superior)
- **MySQL** o **PostgreSQL** (v8 o superior)
- **Git**

### Verificar instalación:
```bash
node --version
npm --version
java -version
mvn --version
```

---

## 📥 Instalación

### 1. Clonar el Repositorio

```bash
git clone https://github.com/Estudiante-leonardo/Ejercicio.git
cd Ejercicio
```

### 2. Configurar el Backend (Spring Boot)

```bash
cd backend

# Instalar dependencias
mvn clean install

# Compilar el proyecto
mvn compile
```

### 3. Configurar el Frontend (React)

```bash
cd ../frontend

# Instalar dependencias
npm install
# o
yarn install
```

---

## ⚙️ Configuración

### Backend - Archivo `application.properties`

Crea el archivo `src/main/resources/application.properties`:

```properties
# Servidor
server.port=8080
server.servlet.context-path=/api

# Base de Datos
spring.datasource.url=jdbc:mysql://localhost:3306/tienda_db
spring.datasource.username=root
spring.datasource.password=tu_password
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver

# JPA/Hibernate
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=false
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.MySQL8Dialect
spring.jpa.properties.hibernate.format_sql=true

# JWT
jwt.secret=tu_clave_secreta_muy_segura_de_al_menos_256_bits
jwt.expiration=86400000

# CORS
cors.allowed-origins=http://localhost:5173,http://localhost:3000

# Logging
logging.level.root=INFO
logging.level.com.tienda=DEBUG
```

### Frontend - Variables de Entorno

Crea el archivo `.env` en la carpeta frontend:

```env
VITE_API_URL=http://localhost:8080/api
VITE_APP_NAME=Tienda Online
VITE_APP_VERSION=1.0.0
```

### Base de Datos - Script Inicial

```sql
CREATE DATABASE tienda_db;
USE tienda_db;

-- Las tablas se crearán automáticamente con Hibernate (ddl-auto=update)
```

---

## 🚀 Uso

### Ejecutar el Backend

```bash
cd backend

# Usando Maven
mvn spring-boot:run

# O compilar y ejecutar el JAR
mvn clean package
java -jar target/tienda-backend-1.0.0.jar
```

El backend estará disponible en: `http://localhost:8080/api`

### Ejecutar el Frontend

```bash
cd frontend

# Con npm
npm run dev

# O con yarn
yarn dev
```

El frontend estará disponible en: `http://localhost:5173`

---

## 📁 Estructura del Proyecto

```
Ejercicio/
│
├── backend/
│   ├── src/
│   │   ├── main/
│   │   │   ├── java/com/tienda/
│   │   │   │   ├── TiendaApplication.java
│   │   │   │   ├── config/
│   │   │   │   │   ├── SecurityConfig.java
│   │   │   │   │   ├── CorsConfig.java
│   │   │   │   │   └── JwtConfig.java
│   │   │   │   ├── controller/
│   │   │   │   │   ├── ProductoController.java
│   │   │   │   │   ├── UsuarioController.java
│   │   │   │   │   ├── PedidoController.java
│   │   │   │   │   └── AuthController.java
│   │   │   │   ├── service/
│   │   │   │   │   ├── ProductoService.java
│   │   │   │   │   ├── UsuarioService.java
│   │   │   │   │   ├── PedidoService.java
│   │   │   │   │   └── AuthService.java
│   │   │   │   ├── repository/
│   │   │   │   │   ├── ProductoRepository.java
│   │   │   │   │   ├── UsuarioRepository.java
│   │   │   │   │   └── PedidoRepository.java
│   │   │   │   ├── model/
│   │   │   │   │   ├── Producto.java
│   │   │   │   │   ├── Usuario.java
│   │   │   │   │   ├── Pedido.java
│   │   │   │   │   └── DetallePedido.java
│   │   │   │   ├── dto/
│   │   │   │   │   ├── ProductoDTO.java
│   │   │   │   │   ├── UsuarioDTO.java
│   │   │   │   │   └── PedidoDTO.java
│   │   │   │   ├── exception/
│   │   │   │   │   ├── ResourceNotFoundException.java
│   │   │   │   │   └── GlobalExceptionHandler.java
│   │   │   │   └── security/
│   │   │   │       ├── JwtTokenProvider.java
│   │   │   │       └── JwtAuthenticationFilter.java
│   │   │   └── resources/
│   │   │       └── application.properties
│   │   └── test/
│   ├── pom.xml
│   └── .gitignore
│
├── frontend/
│   ├── src/
│   │   ├── components/
│   │   │   ├── Header.jsx
│   │   │   ├── Footer.jsx
│   │   │   ├── ProductCard.jsx
│   │   │   ├── Navbar.jsx
│   │   │   └── ProtectedRoute.jsx
│   │   ├── pages/
│   │   │   ├── Home.jsx
│   │   │   ├── ProductList.jsx
│   │   │   ├── ProductDetail.jsx
│   │   │   ├── Cart.jsx
│   │   │   ├── Checkout.jsx
│   │   │   ├── Login.jsx
│   │   │   ├── Register.jsx
│   │   │   ├── Profile.jsx
│   │   │   └── Orders.jsx
│   │   ├── services/
│   │   │   ├── api.js
│   │   │   ├── authService.js
│   │   │   ├── productService.js
│   │   │   └── orderService.js
│   │   ├── redux/
│   │   │   ├── store.js
│   │   │   ├── cartSlice.js
│   │   │   ├── authSlice.js
│   │   │   └── productSlice.js
│   │   ├── App.jsx
│   │   ├── main.jsx
│   │   └── index.css
│   ├── public/
│   ├── .env
│   ├── vite.config.js
│   ├── package.json
│   └── .gitignore
│
├── README.md
└── .gitignore
```

---

## 🔌 API Endpoints

### Autenticación
| Método | Endpoint | Descripción |
|--------|----------|------------|
| POST | `/auth/register` | Registrar nuevo usuario |
| POST | `/auth/login` | Iniciar sesión |
| POST | `/auth/logout` | Cerrar sesión |
| POST | `/auth/refresh` | Renovar token JWT |

### Productos
| Método | Endpoint | Descripción |
|--------|----------|------------|
| GET | `/productos` | Obtener todos los productos |
| GET | `/productos/{id}` | Obtener producto por ID |
| GET | `/productos/buscar?q=termino` | Buscar productos |
| POST | `/productos` | Crear nuevo producto (Admin) |
| PUT | `/productos/{id}` | Actualizar producto (Admin) |
| DELETE | `/productos/{id}` | Eliminar producto (Admin) |

### Usuarios
| Método | Endpoint | Descripción |
|--------|----------|------------|
| GET | `/usuarios/perfil` | Obtener perfil del usuario actual |
| PUT | `/usuarios/perfil` | Actualizar perfil |
| GET | `/usuarios/{id}` | Obtener usuario por ID (Admin) |

### Pedidos
| Método | Endpoint | Descripción |
|--------|----------|------------|
| GET | `/pedidos` | Obtener pedidos del usuario |
| GET | `/pedidos/{id}` | Obtener detalles del pedido |
| POST | `/pedidos` | Crear nuevo pedido |
| PUT | `/pedidos/{id}` | Actualizar estado del pedido (Admin) |
| DELETE | `/pedidos/{id}` | Cancelar pedido |

---

## ⚛️ Componentes React

### Componentes Principales

#### Header.jsx
```jsx
// Barra de navegación superior
// - Logo de la tienda
// - Buscador de productos
// - Enlace al carrito con contador
// - Menú de usuario
```

#### ProductCard.jsx
```jsx
// Tarjeta de producto
// - Imagen del producto
// - Nombre y descripción
// - Precio
// - Botón "Agregar al carrito"
// - Enlace a detalles
```

#### Navbar.jsx
```jsx
// Navegación principal
// - Categorías
// - Enlaces de usuario
// - Búsqueda avanzada
```

### Páginas Principales

- **Home**: Página de inicio con destacados
- **ProductList**: Catálogo completo con filtros
- **ProductDetail**: Detalles del producto
- **Cart**: Carrito de compras
- **Checkout**: Proceso de compra
- **Login/Register**: Autenticación
- **Profile**: Perfil de usuario
- **Orders**: Historial de pedidos

---

## 🗄️ Base de Datos

### Entidades Principales

```sql
-- Usuarios
CREATE TABLE usuarios (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    telefono VARCHAR(20),
    direccion TEXT,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    activo BOOLEAN DEFAULT TRUE
);

-- Productos
CREATE TABLE productos (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(200) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,
    categoria VARCHAR(100),
    imagen_url VARCHAR(500),
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    activo BOOLEAN DEFAULT TRUE
);

-- Pedidos
CREATE TABLE pedidos (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    usuario_id BIGINT NOT NULL,
    fecha_pedido TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total DECIMAL(10,2) NOT NULL,
    estado VARCHAR(50) DEFAULT 'PENDIENTE',
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- Detalles del Pedido
CREATE TABLE detalles_pedido (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    pedido_id BIGINT NOT NULL,
    producto_id BIGINT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (pedido_id) REFERENCES pedidos(id),
    FOREIGN KEY (producto_id) REFERENCES productos(id)
);
```

---

## 🔐 Autenticación

El sistema utiliza **JWT (JSON Web Tokens)** para la autenticación:

1. **Registro**: Usuario se registra con email y contraseña
2. **Login**: Se generan tokens de acceso y refresco
3. **Solicitudes**: Token se envía en el header `Authorization: Bearer <token>`
4. **Renovación**: Token se puede renovar antes de expirar
5. **Logout**: Token se invalida en el servidor

### Flujo de Autenticación

```
Usuario → Login → AuthController → AuthService → JWT generado → Frontend almacena token
```

---

## 🧪 Testing

### Backend (Spring Boot)
```bash
mvn test
```

### Frontend (React)
```bash
npm run test
# o
yarn test
```

---

## 📝 Ejemplos de Uso

### Registrar Usuario (Frontend)

```javascript
// authService.js
const register = async (userData) => {
  try {
    const response = await api.post('/auth/register', userData);
    localStorage.setItem('token', response.data.token);
    return response.data;
  } catch (error) {
    console.error('Error al registrar:', error);
  }
};
```

### Obtener Productos (Frontend)

```javascript
// productService.js
const getProducts = async (filters = {}) => {
  try {
    const response = await api.get('/productos', { params: filters });
    return response.data;
  } catch (error) {
    console.error('Error al obtener productos:', error);
  }
};
```

### Crear Pedido (Backend)

```java
// PedidoController.java
@PostMapping
public ResponseEntity<PedidoDTO> crearPedido(@RequestBody PedidoDTO pedidoDTO) {
    PedidoDTO pedidoCreado = pedidoService.crearPedido(pedidoDTO);
    return new ResponseEntity<>(pedidoCreado, HttpStatus.CREATED);
}
```

---

## 🐛 Solución de Problemas

### Error de CORS
- Verificar configuración en `CorsConfig.java`
- Asegurar que `VITE_API_URL` esté correcta en `.env`

### Conexión a Base de Datos
```bash
# Verificar que MySQL está corriendo
# Windows: net start MySQL80
# Linux/Mac: sudo systemctl start mysql
```

### Token JWT Inválido
- Limpiar localStorage en el navegador
- Verificar que la clave secreta es la misma en backend

### Puertos en Uso
```bash
# Cambiar puerto backend en application.properties
# Cambiar puerto frontend en vite.config.js
```

---

## 📚 Recursos Útiles

- [React Documentation](https://react.dev)
- [Spring Boot Documentation](https://spring.io/projects/spring-boot)
- [Redux Documentation](https://redux.js.org)
- [JWT.io](https://jwt.io)
- [MySQL Documentation](https://dev.mysql.com/doc/)

---

## 👨‍💻 Autor

**Estudiante-leonardo**

---

## 📄 Licencia

Este proyecto está bajo la licencia MIT. Ver el archivo `LICENSE` para más detalles.

---

## 🤝 Contribución

Las contribuciones son bienvenidas. Para contribuir:

1. Fork el repositorio
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

---

## ✅ Checklist de Desarrollo

- [ ] Configurar backend con Spring Boot
- [ ] Configurar frontend con React
- [ ] Implementar autenticación JWT
- [ ] Crear entidades y repositorios
- [ ] Implementar servicios REST
- [ ] Desarrollar interfaz de usuario
- [ ] Integrar Redux para estado global
- [ ] Implementar carrito de compras
- [ ] Crear sistema de pedidos
- [ ] Realizar testing
- [ ] Desplegar a producción
- [ ] Documentar API

---

**Última actualización**: 2026-05-07

¡Gracias por usar Tienda Online! 🙌
