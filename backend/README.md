# 🚀 Backend - Tienda Online (Spring Boot)

Una API RESTful robusta y segura desarrollada con **Spring Boot 3.x** que proporciona todas las funcionalidades de una tienda online.

---

## 📋 Tabla de Contenidos

- [Características](#características)
- [Tecnologías](#tecnologías)
- [Requisitos Previos](#requisitos-previos)
- [Instalación](#instalación)
- [Configuración](#configuración)
- [Estructura del Proyecto](#estructura-del-proyecto)
- [Modelos de Datos](#modelos-de-datos)
- [API Endpoints](#api-endpoints)
- [Autenticación JWT](#autenticación-jwt)
- [Servicios](#servicios)
- [Repositorios](#repositorios)
- [Controladores](#controladores)
- [Manejo de Excepciones](#manejo-de-excepciones)
- [Testing](#testing)
- [Troubleshooting](#troubleshooting)

---

## ✨ Características

- ✅ **API RESTful Completa** - CRUD para productos, usuarios, pedidos
- ✅ **Autenticación JWT** - Token-based authentication seguro
- ✅ **Autorización por Roles** - USER, ADMIN, MODERATOR
- ✅ **Validación de Datos** - Bean Validation en todos los DTOs
- ✅ **Manejo de Excepciones** - Global exception handler
- ✅ **Seguridad** - Spring Security con CORS configurado
- ✅ **Base de Datos** - JPA/Hibernate con MySQL
- ✅ **Paginación** - Implementada en listados
- ✅ **Filtrado y Búsqueda** - Por categoría, precio, disponibilidad
- ✅ **Logging** - Con SLF4J y Logback
- ✅ **API Documentation** - Swagger/OpenAPI ready
- ✅ **Transacciones** - @Transactional en operaciones críticas

---

## 🛠️ Tecnologías

| Tecnología | Versión | Propósito |
|-----------|---------|----------|
| **Spring Boot** | 3.x | Framework principal |
| **Spring Security** | 6.x | Autenticación y autorización |
| **Spring Data JPA** | 3.x | Acceso a datos |
| **Spring Validation** | 3.x | Validación de datos |
| **MySQL** | 8.x | Base de datos |
| **JWT** | 0.11.x | Token de autenticación |
| **Lombok** | 1.18.x | Reducir boilerplate |
| **Maven** | 3.8+ | Gestor de dependencias |
| **JUnit 5** | - | Testing |
| **Mockito** | - | Mocking en tests |

---

## 📦 Requisitos Previos

- **Java JDK** 17 o superior
- **Maven** 3.8 o superior
- **MySQL** 8.0 o superior
- **Git**

### Verificar instalación:
```bash
java -version
mvn --version
mysql --version
```

---

## 📥 Instalación

### 1. Clonar el Repositorio

```bash
git clone https://github.com/Estudiante-leonardo/Ejercicio.git
cd Ejercicio/backend
```

### 2. Instalar Dependencias

```bash
mvn clean install
```

### 3. Compilar el Proyecto

```bash
mvn compile
```

### 4. Ejecutar la Aplicación

```bash
# Opción 1: Con Maven
mvn spring-boot:run

# Opción 2: Compilar y ejecutar JAR
mvn clean package
java -jar target/tienda-backend-1.0.0.jar
```

La aplicación estará disponible en: **http://localhost:8080/api**

---

## ⚙️ Configuración

### Archivo `application.properties`

Crea o edita el archivo `src/main/resources/application.properties`:

```properties
# ==========================================
# SERVIDOR
# ==========================================
server.port=8080
server.servlet.context-path=/api
server.servlet.encoding.charset=UTF-8
server.servlet.encoding.enabled=true
server.servlet.encoding.force=true

# ==========================================
# BASE DE DATOS
# ==========================================
spring.datasource.url=jdbc:mysql://localhost:3306/tienda_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true
spring.datasource.username=root
spring.datasource.password=tu_password
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver

# Connection Pool
spring.datasource.hikari.maximum-pool-size=10
spring.datasource.hikari.minimum-idle=5
spring.datasource.hikari.connection-timeout=30000

# ==========================================
# JPA / HIBERNATE
# ==========================================
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=false
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.MySQL8Dialect
spring.jpa.properties.hibernate.format_sql=true
spring.jpa.properties.hibernate.use_sql_comments=true

# ==========================================
# JWT
# ==========================================
jwt.secret=tu_clave_secreta_muy_segura_minimo_256_bits_de_longitud_para_hs256
jwt.expiration=86400000
jwt.refresh-expiration=604800000

# ==========================================
# CORS
# ==========================================
cors.allowed-origins=http://localhost:5173,http://localhost:3000,http://127.0.0.1:5173
cors.allowed-methods=GET,POST,PUT,DELETE,OPTIONS
cors.allowed-headers=*
cors.allow-credentials=true

# ==========================================
# LOGGING
# ==========================================
logging.level.root=INFO
logging.level.com.tienda=DEBUG
logging.level.org.springframework.security=DEBUG
logging.level.org.hibernate.SQL=DEBUG
logging.pattern.console=%d{yyyy-MM-dd HH:mm:ss} - %msg%n
logging.file.name=logs/tienda.log

# ==========================================
# PAGINACIÓN
# ==========================================
spring.data.web.pageable.default-page-size=10
spring.data.web.pageable.max-page-size=100

# ==========================================
# JACKSON - JSON
# ==========================================
spring.jackson.serialization.write-dates-as-timestamps=false
spring.jackson.time-zone=UTC
spring.jackson.default-property-inclusion=non_null

# ==========================================
# ACTUATOR
# ==========================================
management.endpoints.web.exposure.include=health,info,metrics
management.endpoint.health.show-details=when-authorized
```

### Archivo `application-dev.properties`

Para desarrollo:

```properties
spring.jpa.hibernate.ddl-auto=create-drop
spring.jpa.show-sql=true
logging.level.root=DEBUG
logging.level.com.tienda=DEBUG
```

### Archivo `application-prod.properties`

Para producción:

```properties
spring.jpa.hibernate.ddl-auto=validate
spring.jpa.show-sql=false
logging.level.root=WARN
logging.level.com.tienda=INFO
cors.allowed-origins=https://tudominio.com
```

---

## 📁 Estructura del Proyecto

```
backend/
│
├── src/
│   ├── main/
│   │   ├── java/com/tienda/
│   │   │   ├── TiendaApplication.java
│   │   │   │
│   │   │   ├── config/
│   │   │   │   ├── SecurityConfig.java
│   │   │   │   ├── CorsConfig.java
│   │   │   │   ├── JwtConfig.java
│   │   │   │   └── WebConfig.java
│   │   │   │
│   │   │   ├── controller/
│   │   │   │   ├── AuthController.java
│   │   │   │   ├── ProductoController.java
│   │   │   │   ├── UsuarioController.java
│   │   │   │   ├── PedidoController.java
│   │   │   │   ├── CarritoController.java
│   │   │   │   └── CategoriaController.java
│   │   │   │
│   │   │   ├── service/
│   │   │   │   ├── AuthService.java
│   │   │   │   ├── ProductoService.java
│   │   │   │   ├── UsuarioService.java
│   │   │   │   ├── PedidoService.java
│   │   │   │   ├── CarritoService.java
│   │   │   │   └── EmailService.java
│   │   │   │
│   │   │   ├── repository/
│   │   │   │   ├── UsuarioRepository.java
│   │   │   │   ├── ProductoRepository.java
│   │   │   │   ├── PedidoRepository.java
│   │   │   │   ├── CarritoRepository.java
│   │   │   │   └── CategoriaRepository.java
│   │   │   │
│   │   │   ├── model/
│   │   │   │   ├── Usuario.java
│   │   │   │   ├── Producto.java
│   │   │   │   ├── Pedido.java
│   │   │   │   ├── DetallePedido.java
│   │   │   │   ├── Categoria.java
│   │   │   │   ├── CarritoItem.java
│   │   │   │   └── Resena.java
│   │   │   │
│   │   │   ├── dto/
│   │   │   │   ├── AuthRequest.java
│   │   │   │   ├── AuthResponse.java
│   │   │   │   ├── UsuarioDTO.java
│   │   │   │   ├── ProductoDTO.java
│   │   │   │   ├── PedidoDTO.java
│   │   │   │   └── ErrorResponse.java
│   │   │   │
│   │   │   ├── exception/
│   │   │   │   ├── ResourceNotFoundException.java
│   │   │   │   ├── BadRequestException.java
│   │   │   │   ├── UnauthorizedException.java
│   │   │   │   ├── ForbiddenException.java
│   │   │   │   └── GlobalExceptionHandler.java
│   │   │   │
│   │   │   ├── security/
│   │   │   │   ├── JwtTokenProvider.java
│   │   │   │   ├── JwtAuthenticationFilter.java
│   │   │   │   ├── CustomUserDetailsService.java
│   │   │   │   └── CustomUserDetails.java
│   │   │   │
│   │   │   ├── mapper/
│   │   │   │   ├── UsuarioMapper.java
│   │   │   │   ├── ProductoMapper.java
│   │   │   │   └── PedidoMapper.java
│   │   │   │
│   │   │   └── util/
│   │   │       ├── Constants.java
│   │   │       ├── DateUtil.java
│   │   │       └── ValidationUtil.java
│   │   │
│   │   └── resources/
│   │       ├── application.properties
│   │       ├── application-dev.properties
│   │       ├── application-prod.properties
│   │       └── db/
│   │           └── migration/
│   │
│   └── test/
│       ├── java/com/tienda/
│       │   ├── service/
│       │   │   └── AuthServiceTest.java
│       │   ├── controller/
│       │   │   └── AuthControllerTest.java
│       │   └── repository/
│       │       └── UsuarioRepositoryTest.java
│       └── resources/
│           └── application-test.properties
│
├── pom.xml
├── .gitignore
└── README.md
```

---

## 📊 Modelos de Datos

### Usuario.java
```java
@Entity
@Table(name = "usuarios")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Usuario {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(nullable = false, length = 100)
    private String nombre;
    
    @Column(nullable = false, unique = true, length = 100)
    @Email
    private String email;
    
    @Column(nullable = false)
    private String password;
    
    @Column(length = 20)
    private String telefono;
    
    @Column(columnDefinition = "TEXT")
    private String direccion;
    
    @Column(nullable = false, columnDefinition = "BOOLEAN DEFAULT true")
    private Boolean activo;
    
    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private Rol rol;
    
    @Column(nullable = false, updatable = false)
    @CreationTimestamp
    private LocalDateTime fechaRegistro;
    
    @Column(nullable = false)
    @UpdateTimestamp
    private LocalDateTime ultimaActualizacion;
    
    @OneToMany(mappedBy = "usuario", cascade = CascadeType.ALL)
    private List<Pedido> pedidos;
}

public enum Rol {
    USER, ADMIN, MODERATOR
}
```

### Producto.java
```java
@Entity
@Table(name = "productos")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Producto {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(nullable = false, length = 200)
    private String nombre;
    
    @Column(columnDefinition = "TEXT")
    private String descripcion;
    
    @Column(nullable = false)
    @Positive
    private BigDecimal precio;
    
    @Column(nullable = false)
    @PositiveOrZero
    private Integer stock;
    
    @Column(nullable = false)
    @PositiveOrZero
    private Integer stockMinimo;
    
    @ManyToOne
    @JoinColumn(name = "categoria_id", nullable = false)
    private Categoria categoria;
    
    @Column(length = 500)
    private String imagenUrl;
    
    @Column(nullable = false, columnDefinition = "BOOLEAN DEFAULT true")
    private Boolean activo;
    
    @Column(nullable = false, columnDefinition = "BOOLEAN DEFAULT false")
    private Boolean destacado;
    
    @Column(nullable = false, columnDefinition = "DECIMAL(3,2) DEFAULT 0")
    private BigDecimal rating;
    
    @Column(nullable = false, updatable = false)
    @CreationTimestamp
    private LocalDateTime fechaCreacion;
    
    @Column(nullable = false)
    @UpdateTimestamp
    private LocalDateTime ultimaActualizacion;
    
    @OneToMany(mappedBy = "producto", cascade = CascadeType.ALL)
    private List<DetallePedido> detallesPedido;
    
    @OneToMany(mappedBy = "producto", cascade = CascadeType.ALL)
    private List<Resena> resenas;
}
```

### Pedido.java
```java
@Entity
@Table(name = "pedidos")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Pedido {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(nullable = false, unique = true, length = 50)
    private String numeroPedido;
    
    @ManyToOne
    @JoinColumn(name = "usuario_id", nullable = false)
    private Usuario usuario;
    
    @Column(nullable = false)
    @Positive
    private BigDecimal subtotal;
    
    @Column(nullable = false)
    @PositiveOrZero
    private BigDecimal impuestos;
    
    @Column(nullable = false)
    @PositiveOrZero
    private BigDecimal envio;
    
    @Column(nullable = false)
    @Positive
    private BigDecimal total;
    
    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private EstadoPedido estado;
    
    @Column(columnDefinition = "TEXT")
    private String direccionEntrega;
    
    @Column(nullable = false, updatable = false)
    @CreationTimestamp
    private LocalDateTime fechaPedido;
    
    @Column
    private LocalDateTime fechaEntrega;
    
    @OneToMany(mappedBy = "pedido", cascade = CascadeType.ALL, fetch = FetchType.EAGER)
    private List<DetallePedido> detalles;
}

public enum EstadoPedido {
    PENDIENTE, CONFIRMADO, PREPARANDO, ENVIADO, ENTREGADO, CANCELADO, DEVUELTO
}
```

---

## 🔌 API Endpoints

### Autenticación

```
POST   /auth/register     - Registrar nuevo usuario
POST   /auth/login        - Iniciar sesión (obtener token JWT)
POST   /auth/logout       - Cerrar sesión
POST   /auth/refresh      - Renovar token JWT
POST   /auth/validate     - Validar token actual
```

### Productos

```
GET    /productos                      - Obtener todos los productos (con paginación)
GET    /productos/{id}                 - Obtener producto por ID
GET    /productos/categoria/{catId}    - Obtener productos por categoría
GET    /productos/buscar?q=termino     - Buscar productos
POST   /productos                      - Crear nuevo producto (Admin)
PUT    /productos/{id}                 - Actualizar producto (Admin)
DELETE /productos/{id}                 - Eliminar producto (Admin)
POST   /productos/{id}/rating          - Calificar producto
```

### Usuarios

```
GET    /usuarios/perfil                - Obtener perfil del usuario actual
PUT    /usuarios/perfil                - Actualizar perfil
GET    /usuarios/{id}                  - Obtener usuario por ID (Admin)
PUT    /usuarios/{id}                  - Actualizar usuario (Admin)
DELETE /usuarios/{id}                  - Eliminar usuario (Admin)
GET    /usuarios                       - Obtener todos los usuarios (Admin)
```

### Pedidos

```
GET    /pedidos                        - Obtener pedidos del usuario actual
GET    /pedidos/{id}                   - Obtener detalles del pedido
POST   /pedidos                        - Crear nuevo pedido
PUT    /pedidos/{id}                   - Actualizar estado del pedido (Admin)
DELETE /pedidos/{id}                   - Cancelar pedido
GET    /pedidos/usuario/{usuarioId}    - Obtener pedidos de un usuario (Admin)
```

### Carrito

```
GET    /carrito                        - Obtener carrito del usuario
POST   /carrito/agregar                - Agregar producto al carrito
PUT    /carrito/actualizar/{itemId}    - Actualizar cantidad
DELETE /carrito/eliminar/{itemId}      - Eliminar del carrito
DELETE /carrito/vaciar                 - Vaciar carrito
```

### Categorías

```
GET    /categorias                     - Obtener todas las categorías
GET    /categorias/{id}                - Obtener categoría por ID
POST   /categorias                     - Crear categoría (Admin)
PUT    /categorias/{id}                - Actualizar categoría (Admin)
DELETE /categorias/{id}                - Eliminar categoría (Admin)
```

---

## 🔐 Autenticación JWT

### Flujo de Autenticación

```
1. Cliente envía credenciales → POST /auth/login
2. Servidor valida y genera JWT
3. Cliente almacena token (localStorage/sessionStorage)
4. Cliente envía token en header: Authorization: Bearer <token>
5. Servidor valida token en cada request
6. Si expira, cliente puede renovar con /auth/refresh
```

### JwtTokenProvider.java

```java
@Component
public class JwtTokenProvider {
    
    @Value("${jwt.secret}")
    private String jwtSecret;
    
    @Value("${jwt.expiration}")
    private long jwtExpirationMs;
    
    public String generateToken(UserDetails userDetails) {
        return Jwts.builder()
            .setSubject(userDetails.getUsername())
            .claim("roles", userDetails.getAuthorities())
            .setIssuedAt(new Date())
            .setExpiration(new Date(System.currentTimeMillis() + jwtExpirationMs))
            .signWith(SignatureAlgorithm.HS512, jwtSecret)
            .compact();
    }
    
    public String getUsernameFromToken(String token) {
        return Jwts.parser()
            .setSigningKey(jwtSecret)
            .parseClaimsJws(token)
            .getBody()
            .getSubject();
    }
    
    public boolean validateToken(String token) {
        try {
            Jwts.parser().setSigningKey(jwtSecret).parseClaimsJws(token);
            return true;
        } catch (JwtException | IllegalArgumentException e) {
            return false;
        }
    }
}
```

### SecurityConfig.java

```java
@Configuration
@EnableWebSecurity
public class SecurityConfig {
    
    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        http
            .cors()
            .and()
            .csrf().disable()
            .authorizeHttpRequests(authz -> authz
                .requestMatchers("/auth/**").permitAll()
                .requestMatchers("/productos/buscar", "/productos/**").permitAll()
                .requestMatchers("/categorias/**").permitAll()
                .requestMatchers("/admin/**").hasRole("ADMIN")
                .anyRequest().authenticated()
            )
            .addFilterBefore(jwtAuthenticationFilter(), UsernamePasswordAuthenticationFilter.class);
        
        return http.build();
    }
    
    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }
}
```

---

## 📝 Controladores

### AuthController.java

```java
@RestController
@RequestMapping("/auth")
public class AuthController {
    
    @PostMapping("/register")
    public ResponseEntity<?> register(@Valid @RequestBody AuthRequest authRequest) {
        authService.register(authRequest);
        return ResponseEntity.ok("Usuario registrado exitosamente");
    }
    
    @PostMapping("/login")
    public ResponseEntity<?> login(@Valid @RequestBody AuthRequest authRequest) {
        String token = authService.login(authRequest);
        return ResponseEntity.ok(new AuthResponse(token));
    }
    
    @PostMapping("/logout")
    public ResponseEntity<?> logout() {
        return ResponseEntity.ok("Sesión cerrada");
    }
}
```

### ProductoController.java

```java
@RestController
@RequestMapping("/productos")
public class ProductoController {
    
    @GetMapping
    public ResponseEntity<?> obtenerProductos(
        @RequestParam(defaultValue = "0") int page,
        @RequestParam(defaultValue = "10") int size,
        @RequestParam(required = false) Long categoriaId,
        @RequestParam(required = false) String nombre
    ) {
        Page<ProductoDTO> productos = productoService.obtenerProductos(page, size, categoriaId, nombre);
        return ResponseEntity.ok(productos);
    }
    
    @GetMapping("/{id}")
    public ResponseEntity<?> obtenerProductoPorId(@PathVariable Long id) {
        ProductoDTO producto = productoService.obtenerPorId(id);
        return ResponseEntity.ok(producto);
    }
    
    @PostMapping
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<?> crearProducto(@Valid @RequestBody ProductoDTO productoDTO) {
        ProductoDTO nuevo = productoService.crear(productoDTO);
        return new ResponseEntity<>(nuevo, HttpStatus.CREATED);
    }
    
    @PutMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<?> actualizarProducto(
        @PathVariable Long id,
        @Valid @RequestBody ProductoDTO productoDTO
    ) {
        ProductoDTO actualizado = productoService.actualizar(id, productoDTO);
        return ResponseEntity.ok(actualizado);
    }
    
    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<?> eliminarProducto(@PathVariable Long id) {
        productoService.eliminar(id);
        return ResponseEntity.ok("Producto eliminado");
    }
}
```

---

## 💼 Servicios

### ProductoService.java

```java
@Service
@Transactional
public class ProductoService {
    
    @Autowired
    private ProductoRepository productoRepository;
    
    @Autowired
    private ProductoMapper productoMapper;
    
    public Page<ProductoDTO> obtenerProductos(int page, int size, Long categoriaId, String nombre) {
        Pageable pageable = PageRequest.of(page, size, Sort.by("id").descending());
        
        Page<Producto> productos = productoRepository.findByCriteria(categoriaId, nombre, pageable);
        return productos.map(productoMapper::toDTO);
    }
    
    public ProductoDTO obtenerPorId(Long id) {
        Producto producto = productoRepository.findById(id)
            .orElseThrow(() -> new ResourceNotFoundException("Producto no encontrado"));
        return productoMapper.toDTO(producto);
    }
    
    public ProductoDTO crear(ProductoDTO dto) {
        Producto producto = productoMapper.toEntity(dto);
        Producto guardado = productoRepository.save(producto);
        return productoMapper.toDTO(guardado);
    }
    
    public ProductoDTO actualizar(Long id, ProductoDTO dto) {
        Producto producto = productoRepository.findById(id)
            .orElseThrow(() -> new ResourceNotFoundException("Producto no encontrado"));
        
        productoMapper.updateEntity(dto, producto);
        Producto actualizado = productoRepository.save(producto);
        return productoMapper.toDTO(actualizado);
    }
    
    public void eliminar(Long id) {
        if (!productoRepository.existsById(id)) {
            throw new ResourceNotFoundException("Producto no encontrado");
        }
        productoRepository.deleteById(id);
    }
}
```

---

## 🗄️ Repositorios

### ProductoRepository.java

```java
@Repository
public interface ProductoRepository extends JpaRepository<Producto, Long> {
    
    List<Producto> findByCategoria(Categoria categoria);
    
    Page<Producto> findByNombreContainingIgnoreCase(String nombre, Pageable pageable);
    
    List<Producto> findByPrecioBetween(BigDecimal minPrice, BigDecimal maxPrice);
    
    List<Producto> findByActivoTrue(Sort sort);
    
    @Query("SELECT p FROM Producto p WHERE p.activo = true AND " +
           "(:categoriaId IS NULL OR p.categoria.id = :categoriaId) AND " +
           "(:nombre IS NULL OR p.nombre ILIKE %:nombre%)")
    Page<Producto> findByCriteria(
        @Param("categoriaId") Long categoriaId,
        @Param("nombre") String nombre,
        Pageable pageable
    );
}
```

---

## ❌ Manejo de Excepciones

### GlobalExceptionHandler.java

```java
@RestControllerAdvice
public class GlobalExceptionHandler {
    
    @ExceptionHandler(ResourceNotFoundException.class)
    public ResponseEntity<?> handleResourceNotFound(ResourceNotFoundException ex) {
        ErrorResponse error = new ErrorResponse("NOT_FOUND", ex.getMessage());
        return new ResponseEntity<>(error, HttpStatus.NOT_FOUND);
    }
    
    @ExceptionHandler(MethodArgumentNotValidException.class)
    public ResponseEntity<?> handleValidationException(MethodArgumentNotValidException ex) {
        Map<String, String> errors = new HashMap<>();
        ex.getBindingResult().getFieldErrors().forEach(error ->
            errors.put(error.getField(), error.getDefaultMessage())
        );
        ErrorResponse errorResponse = new ErrorResponse("VALIDATION_ERROR", errors.toString());
        return new ResponseEntity<>(errorResponse, HttpStatus.BAD_REQUEST);
    }
    
    @ExceptionHandler(Exception.class)
    public ResponseEntity<?> handleGlobalException(Exception ex) {
        ErrorResponse error = new ErrorResponse("INTERNAL_SERVER_ERROR", "Ocurrió un error interno");
        return new ResponseEntity<>(error, HttpStatus.INTERNAL_SERVER_ERROR);
    }
}
```

---

## 🧪 Testing

### Ejecutar Tests

```bash
# Todos los tests
mvn test

# Test específico
mvn test -Dtest=AuthControllerTest

# Con cobertura
mvn test jacoco:report
```

### Ejemplo de Test

```java
@SpringBootTest
@AutoConfigureMockMvc
public class ProductoControllerTest {
    
    @Autowired
    private MockMvc mockMvc;
    
    @MockBean
    private ProductoService productoService;
    
    @Test
    public void testObtenerProductos() throws Exception {
        // Given
        List<ProductoDTO> productos = new ArrayList<>();
        
        // When & Then
        mockMvc.perform(get("/productos"))
            .andExpect(status().isOk());
    }
}
```

---

## 🐛 Troubleshooting

### Error de Conexión a Base de Datos

```bash
# Verificar que MySQL está corriendo
mysql -u root -p

# Crear base de datos
CREATE DATABASE tienda_db;

# Verificar credenciales en application.properties
```

### Error de Puerto en Uso

```bash
# Cambiar puerto en application.properties
server.port=8081

# O terminar proceso en el puerto actual
# Windows: netstat -ano | findstr :8080
# Linux: lsof -i :8080
```

### Token JWT Inválido

- Verificar que la clave secreta es la misma en todas las instancias
- Verificar que el token no ha expirado
- Verificar formato: `Authorization: Bearer <token>`

### Problemas con CORS

```java
// Verificar CorsConfig.java
@Configuration
public class CorsConfig implements WebMvcConfigurer {
    @Override
    public void addCorsMappings(CorsRegistry registry) {
        registry.addMapping("/api/**")
            .allowedOrigins("http://localhost:5173")
            .allowedMethods("*")
            .allowedHeaders("*")
            .allowCredentials(true);
    }
}
```

---

## 📚 Recursos Útiles

- [Spring Boot Documentation](https://spring.io/projects/spring-boot)
- [Spring Security Documentation](https://spring.io/projects/spring-security)
- [Spring Data JPA Documentation](https://spring.io/projects/spring-data-jpa)
- [JWT.io](https://jwt.io)
- [MySQL Documentation](https://dev.mysql.com/doc/)
- [Maven Documentation](https://maven.apache.org/guides/)

---

## 👨‍💻 Notas del Desarrollo

- Usar DTOs para exposición de datos
- Mapeos entre entidades y DTOs con MapStruct/ModelMapper
- Usar `@Transactional` en métodos que modifican datos
- Validación con `@Valid` en controladores
- Logging en puntos críticos
- Tests para servicios y controladores
- Documentación de API con Swagger/OpenAPI
- Manejo de excepciones personalizado
- Paginación en listados grandes

---

**Última actualización**: 2026-05-07
