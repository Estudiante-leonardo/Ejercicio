# ⚛️ Frontend - Tienda Online (React)

Una interfaz moderna y responsiva desarrollada con **React 18.x** y **Vite** que proporciona una experiencia de compra completa.

---

## 📋 Tabla de Contenidos

- [Características](#características)
- [Tecnologías](#tecnologías)
- [Requisitos Previos](#requisitos-previos)
- [Instalación](#instalación)
- [Configuración](#configuración)
- [Estructura del Proyecto](#estructura-del-proyecto)
- [Componentes](#componentes)
- [Páginas](#páginas)
- [Redux Store](#redux-store)
- [Servicios API](#servicios-api)
- [Enrutamiento](#enrutamiento)
- [Estilos](#estilos)
- [Testing](#testing)
- [Deploy](#deploy)
- [Troubleshooting](#troubleshooting)

---

## ✨ Características

- ✅ **Interfaz Responsiva** - Compatible con móviles, tablets y desktops
- ✅ **Catálogo de Productos** - Con filtros, búsqueda y paginación
- ✅ **Carrito de Compras** - Persistente en localStorage
- ✅ **Sistema de Autenticación** - Login/Register con JWT
- ✅ **Gestión de Estado** - Redux para estado global
- ✅ **Historial de Pedidos** - Ver compras anteriores
- ✅ **Perfil de Usuario** - Editar información personal
- ✅ **Reseñas de Productos** - Calificaciones y comentarios
- ✅ **Interfaz de Admin** - Panel para gestionar productos
- ✅ **Notificaciones** - Toast notifications con feedback

---

## 🛠️ Tecnologías

| Tecnología | Versión | Propósito |
|-----------|---------|----------|
| **React** | 18.x | Framework UI |
| **Vite** | 4.x | Build tool |
| **React Router** | 6.x | Enrutamiento |
| **Redux Toolkit** | 1.x | Gestión de estado |
| **Axios** | 1.x | Cliente HTTP |
| **Bootstrap** | 5.x | Framework CSS |
| **React Bootstrap** | 2.x | Componentes Bootstrap |
| **React Hot Toast** | - | Notificaciones |
| **React Icons** | - | Iconografía |
| **Moment.js** | - | Manipulación de fechas |

---

## 📦 Requisitos Previos

- **Node.js** v16 o superior
- **npm** v8 o superior o **yarn** v1.22+
- **Git**

### Verificar instalación:
```bash
node --version
npm --version
yarn --version
```

---

## 📥 Instalación

### 1. Clonar el Repositorio

```bash
git clone https://github.com/Estudiante-leonardo/Ejercicio.git
cd Ejercicio/frontend
```

### 2. Instalar Dependencias

Con npm:
```bash
npm install
```

Con yarn:
```bash
yarn install
```

### 3. Iniciar Servidor de Desarrollo

Con npm:
```bash
npm run dev
```

Con yarn:
```bash
yarn dev
```

La aplicación estará disponible en: **http://localhost:5173**

---

## ⚙️ Configuración

### Archivo `.env`

Crea el archivo `.env` en la raíz del proyecto frontend:

```env
# ==========================================
# CONFIGURACIÓN DE API
# ==========================================
VITE_API_URL=http://localhost:8080/api
VITE_API_TIMEOUT=30000

# ==========================================
# INFORMACIÓN DE LA APP
# ==========================================
VITE_APP_NAME=Tienda Online
VITE_APP_VERSION=1.0.0
VITE_APP_DESCRIPTION=Plataforma de compra online

# ==========================================
# FEATURES
# ==========================================
VITE_ENABLE_ADMIN=true
VITE_ENABLE_REVIEWS=true
VITE_ENABLE_RECOMMENDATIONS=true

# ==========================================
# PAGINACIÓN
# ==========================================
VITE_ITEMS_PER_PAGE=12
VITE_MAX_ITEMS_CART=100

# ==========================================
# TIMEOUTS
# ==========================================
VITE_AUTH_TOKEN_TIMEOUT=3600000
VITE_SESSION_TIMEOUT=1800000
```

### Archivo `.env.production`

```env
VITE_API_URL=https://api.tudominio.com
VITE_APP_NAME=Tienda Online
VITE_ENABLE_ADMIN=true
```

### Archivo `vite.config.js`

```javascript
import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

export default defineConfig({
  plugins: [react()],
  server: {
    port: 5173,
    proxy: {
      '/api': {
        target: 'http://localhost:8080',
        changeOrigin: true,
        rewrite: (path) => path.replace(/^\/api/, '/api')
      }
    }
  },
  build: {
    outDir: 'dist',
    sourcemap: false,
    rollupOptions: {
      output: {
        manualChunks: {
          'vendor': ['react', 'react-dom', 'react-router-dom'],
          'redux': ['redux', '@reduxjs/toolkit', 'react-redux'],
          'ui': ['react-bootstrap', 'bootstrap']
        }
      }
    }
  }
})
```

---

## 📁 Estructura del Proyecto

```
frontend/
│
├── src/
│   ├── components/
│   │   ├── common/
│   │   │   ├── Header.jsx
│   │   │   ├── Footer.jsx
│   │   │   ├── Navbar.jsx
│   │   │   ├── SearchBar.jsx
│   │   │   └── Loading.jsx
│   │   │
│   │   ├── products/
│   │   │   ├── ProductCard.jsx
│   │   │   ├── ProductGrid.jsx
│   │   │   ├── ProductFilters.jsx
│   │   │   ├── ProductRating.jsx
│   │   │   └── ProductImage.jsx
│   │   │
│   │   ├── cart/
│   │   │   ├── CartItem.jsx
│   │   │   ├── CartSummary.jsx
│   │   │   └── CartIcon.jsx
│   │   │
│   │   ├── auth/
│   │   │   ├── LoginForm.jsx
│   │   │   ├── RegisterForm.jsx
│   │   │   └── ProtectedRoute.jsx
│   │   │
│   │   └── admin/
│   │       ├── ProductForm.jsx
│   │       ├── ProductTable.jsx
│   │       └── OrderManagement.jsx
│   │
│   ├── pages/
│   │   ├── Home.jsx
│   │   ├── ProductList.jsx
│   │   ├── ProductDetail.jsx
│   │   ├── Cart.jsx
│   │   ├── Checkout.jsx
│   │   ├── OrderConfirmation.jsx
│   │   ├── Login.jsx
│   │   ├── Register.jsx
│   │   ├── Profile.jsx
│   │   ├── Orders.jsx
│   │   ├── OrderDetail.jsx
│   │   ├── Admin.jsx
│   │   ├── NotFound.jsx
│   │   └── Error.jsx
│   │
│   ├── services/
│   │   ├── api.js
│   │   ├── authService.js
│   │   ├── productService.js
│   │   ├── cartService.js
│   │   ├── orderService.js
│   │   └── userService.js
│   │
│   ├── redux/
│   │   ├── store.js
│   │   ├── slices/
│   │   │   ├── authSlice.js
│   │   │   ├── cartSlice.js
│   │   │   ├── productSlice.js
│   │   │   ├── orderSlice.js
│   │   │   └── uiSlice.js
│   │   └── hooks/
│   │       ├── useAppDispatch.js
│   │       └── useAppSelector.js
│   │
│   ├── hooks/
│   │   ├── useAuth.js
│   │   ├── useApi.js
│   │   ├── useDebounce.js
│   │   └── usePagination.js
│   │
│   ├── utils/
│   │   ├── formatters.js
│   │   ├── validators.js
│   │   ├── constants.js
│   │   └── helpers.js
│   │
│   ├── styles/
│   │   ├── index.css
│   │   ├── variables.css
│   │   ├── components.css
│   │   └── responsive.css
│   │
│   ├── App.jsx
│   ├── main.jsx
│   └── index.css
│
├── public/
│   ├── images/
│   ├── icons/
│   └── favicon.ico
│
├── .env
├── .env.development
├── .env.production
├── .gitignore
├── vite.config.js
├── package.json
└── package-lock.json
```

---

## 🧩 Componentes

### Header.jsx
```jsx
import React from 'react';
import { Navbar, Nav, Container } from 'react-bootstrap';
import { useSelector } from 'react-redux';
import { Link } from 'react-router-dom';

function Header() {
  const { user } = useSelector(state => state.auth);
  const { items } = useSelector(state => state.cart);

  return (
    <Navbar bg="light" expand="lg" sticky="top">
      <Container>
        <Navbar.Brand as={Link} to="/">
          🛒 Tienda Online
        </Navbar.Brand>
        <Navbar.Toggle aria-controls="basic-navbar-nav" />
        <Navbar.Collapse id="basic-navbar-nav">
          <Nav className="ms-auto">
            <Nav.Link as={Link} to="/">Inicio</Nav.Link>
            <Nav.Link as={Link} to="/productos">Productos</Nav.Link>
            {user ? (
              <>
                <Nav.Link as={Link} to="/perfil">Mi Perfil</Nav.Link>
                <Nav.Link as={Link} to="/pedidos">Mis Pedidos</Nav.Link>
              </>
            ) : (
              <>
                <Nav.Link as={Link} to="/login">Login</Nav.Link>
                <Nav.Link as={Link} to="/register">Registro</Nav.Link>
              </>
            )}
            <Nav.Link as={Link} to="/carrito" className="cart-icon">
              🛍️ Carrito ({items.length})
            </Nav.Link>
          </Nav>
        </Navbar.Collapse>
      </Container>
    </Navbar>
  );
}

export default Header;
```

### ProductCard.jsx
```jsx
import React from 'react';
import { Card, Button } from 'react-bootstrap';
import { Link } from 'react-router-dom';
import { useDispatch } from 'react-redux';
import { addToCart } from '../redux/slices/cartSlice';

function ProductCard({ product }) {
  const dispatch = useDispatch();

  const handleAddToCart = () => {
    dispatch(addToCart(product));
  };

  return (
    <Card className="product-card h-100">
      <Card.Img variant="top" src={product.imagenUrl} />
      <Card.Body>
        <Card.Title>{product.nombre}</Card.Title>
        <Card.Text className="text-muted">
          {product.descripcion?.substring(0, 100)}...
        </Card.Text>
        <div className="d-flex justify-content-between align-items-center">
          <span className="h5 mb-0">${product.precio}</span>
          <div className="rating">
            ⭐ {product.rating || 'N/A'}
          </div>
        </div>
      </Card.Body>
      <Card.Footer className="bg-white">
        <Link to={`/producto/${product.id}`} className="btn btn-outline-primary me-2">
          Ver
        </Link>
        <Button 
          variant="primary" 
          size="sm"
          onClick={handleAddToCart}
        >
          Agregar al carrito
        </Button>
      </Card.Footer>
    </Card>
  );
}

export default ProductCard;
```

---

## 📄 Páginas Principales

### Home.jsx - Página de Inicio
- Productos destacados
- Categorías
- Promociones
- Testimonios

### ProductList.jsx - Catálogo
- Grid de productos con paginación
- Filtros por categoría, precio, rating
- Búsqueda
- Ordenamiento

### ProductDetail.jsx - Detalle del Producto
- Imágenes ampliables
- Descripción completa
- Reseñas y calificaciones
- Agregar al carrito
- Productos relacionados

### Cart.jsx - Carrito de Compras
- Listado de items
- Actualizar cantidades
- Eliminar productos
- Aplicar cupones
- Resumen y checkout

### Checkout.jsx - Proceso de Compra
- Datos de envío
- Método de pago
- Resumen del pedido
- Confirmación

### Login.jsx / Register.jsx - Autenticación
- Formularios validados
- Integración JWT
- Redirección automática

### Profile.jsx - Perfil de Usuario
- Editar datos personales
- Cambiar contraseña
- Direcciones guardadas
- Métodos de pago

### Orders.jsx / OrderDetail.jsx - Historial de Pedidos
- Listado de pedidos
- Estados y tracking
- Detalles de compra
- Opción de reorden

---

## 🔄 Redux Store

### authSlice.js
```javascript
import { createSlice } from '@reduxjs/toolkit';

const authSlice = createSlice({
  name: 'auth',
  initialState: {
    user: null,
    token: localStorage.getItem('token'),
    isLoading: false,
    error: null
  },
  reducers: {
    setUser: (state, action) => {
      state.user = action.payload;
    },
    setToken: (state, action) => {
      state.token = action.payload;
      if (action.payload) {
        localStorage.setItem('token', action.payload);
      } else {
        localStorage.removeItem('token');
      }
    },
    logout: (state) => {
      state.user = null;
      state.token = null;
      localStorage.removeItem('token');
    }
  }
});

export const { setUser, setToken, logout } = authSlice.actions;
export default authSlice.reducer;
```

### cartSlice.js
```javascript
import { createSlice } from '@reduxjs/toolkit';

const cartSlice = createSlice({
  name: 'cart',
  initialState: {
    items: [],
    total: 0
  },
  reducers: {
    addToCart: (state, action) => {
      const existingItem = state.items.find(item => item.id === action.payload.id);
      if (existingItem) {
        existingItem.cantidad++;
      } else {
        state.items.push({ ...action.payload, cantidad: 1 });
      }
    },
    removeFromCart: (state, action) => {
      state.items = state.items.filter(item => item.id !== action.payload);
    },
    updateQuantity: (state, action) => {
      const item = state.items.find(item => item.id === action.payload.id);
      if (item) {
        item.cantidad = action.payload.cantidad;
      }
    },
    clearCart: (state) => {
      state.items = [];
      state.total = 0;
    }
  }
});

export const { addToCart, removeFromCart, updateQuantity, clearCart } = cartSlice.actions;
export default cartSlice.reducer;
```

### store.js
```javascript
import { configureStore } from '@reduxjs/toolkit';
import authReducer from './slices/authSlice';
import cartReducer from './slices/cartSlice';
import productReducer from './slices/productSlice';

export const store = configureStore({
  reducer: {
    auth: authReducer,
    cart: cartReducer,
    products: productReducer
  }
});
```

---

## 🌐 Servicios API

### api.js - Cliente HTTP
```javascript
import axios from 'axios';
import { store } from '../redux/store';

const api = axios.create({
  baseURL: import.meta.env.VITE_API_URL,
  timeout: import.meta.env.VITE_API_TIMEOUT || 30000
});

// Interceptor de request
api.interceptors.request.use((config) => {
  const token = store.getState().auth.token;
  if (token) {
    config.headers.Authorization = `Bearer ${token}`;
  }
  return config;
});

// Interceptor de response
api.interceptors.response.use(
  (response) => response,
  (error) => {
    if (error.response?.status === 401) {
      // Redirigir a login
      window.location.href = '/login';
    }
    return Promise.reject(error);
  }
);

export default api;
```

### productService.js
```javascript
import api from './api';

export const productService = {
  getProducts: (filters) => 
    api.get('/productos', { params: filters }),
  
  getProductById: (id) => 
    api.get(`/productos/${id}`),
  
  searchProducts: (query) => 
    api.get('/productos/buscar', { params: { q: query } }),
  
  getByCategory: (categoryId) => 
    api.get(`/productos/categoria/${categoryId}`),
  
  createProduct: (data) => 
    api.post('/productos', data),
  
  updateProduct: (id, data) => 
    api.put(`/productos/${id}`, data),
  
  deleteProduct: (id) => 
    api.delete(`/productos/${id}`)
};
```

### authService.js
```javascript
import api from './api';

export const authService = {
  register: (userData) => 
    api.post('/auth/register', userData),
  
  login: (credentials) => 
    api.post('/auth/login', credentials),
  
  logout: () => 
    api.post('/auth/logout'),
  
  refreshToken: () => 
    api.post('/auth/refresh'),
  
  getCurrentUser: () => 
    api.get('/usuarios/perfil'),
  
  updateProfile: (data) => 
    api.put('/usuarios/perfil', data)
};
```

---

## 🛣️ Enrutamiento

### App.jsx
```jsx
import React from 'react';
import { BrowserRouter as Router, Routes, Route } from 'react-router-dom';
import Header from './components/common/Header';
import Footer from './components/common/Footer';
import ProtectedRoute from './components/auth/ProtectedRoute';

// Pages
import Home from './pages/Home';
import ProductList from './pages/ProductList';
import ProductDetail from './pages/ProductDetail';
import Cart from './pages/Cart';
import Checkout from './pages/Checkout';
import Login from './pages/Login';
import Register from './pages/Register';
import Profile from './pages/Profile';
import Orders from './pages/Orders';
import OrderDetail from './pages/OrderDetail';
import Admin from './pages/Admin';
import NotFound from './pages/NotFound';

function App() {
  return (
    <Router>
      <Header />
      <main className="main-content">
        <Routes>
          <Route path="/" element={<Home />} />
          <Route path="/productos" element={<ProductList />} />
          <Route path="/producto/:id" element={<ProductDetail />} />
          <Route path="/carrito" element={<Cart />} />
          <Route path="/checkout" element={<ProtectedRoute><Checkout /></ProtectedRoute>} />
          <Route path="/login" element={<Login />} />
          <Route path="/register" element={<Register />} />
          <Route path="/perfil" element={<ProtectedRoute><Profile /></ProtectedRoute>} />
          <Route path="/pedidos" element={<ProtectedRoute><Orders /></ProtectedRoute>} />
          <Route path="/pedido/:id" element={<ProtectedRoute><OrderDetail /></ProtectedRoute>} />
          <Route path="/admin" element={<ProtectedRoute><Admin /></ProtectedRoute>} />
          <Route path="*" element={<NotFound />} />
        </Routes>
      </main>
      <Footer />
    </Router>
  );
}

export default App;
```

---

## 🎨 Estilos

### index.css
```css
:root {
  --primary-color: #007bff;
  --secondary-color: #6c757d;
  --success-color: #28a745;
  --danger-color: #dc3545;
  --warning-color: #ffc107;
  --light-color: #f8f9fa;
  --dark-color: #343a40;
}

* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

body {
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  background-color: var(--light-color);
  color: var(--dark-color);
}

.main-content {
  min-height: calc(100vh - 200px);
  padding: 2rem 0;
}

.product-card {
  transition: transform 0.3s ease, box-shadow 0.3s ease;
  border: none;
  box-shadow: 0 2px 8px rgba(0,0,0,0.1);
}

.product-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 4px 16px rgba(0,0,0,0.15);
}

@media (max-width: 768px) {
  .main-content {
    padding: 1rem 0;
  }
}
```

---

## 🧪 Testing

### Ejecutar Tests

```bash
# Todos los tests
npm run test

# Tests en modo watch
npm run test:watch

# Con cobertura
npm run test:coverage
```

### Ejemplo de Test con React Testing Library

```javascript
import { render, screen } from '@testing-library/react';
import { Provider } from 'react-redux';
import { store } from '../redux/store';
import ProductCard from '../components/products/ProductCard';

describe('ProductCard', () => {
  const mockProduct = {
    id: 1,
    nombre: 'Laptop',
    precio: 999.99,
    imagenUrl: 'image.jpg'
  };

  it('renders product information', () => {
    render(
      <Provider store={store}>
        <ProductCard product={mockProduct} />
      </Provider>
    );
    
    expect(screen.getByText('Laptop')).toBeInTheDocument();
    expect(screen.getByText('$999.99')).toBeInTheDocument();
  });
});
```

---

## 🚀 Deploy

### Compilar para Producción

```bash
npm run build
```

Esto generará una carpeta `dist/` lista para desplegar.

### Deploy en Vercel

```bash
npm install -g vercel
vercel
```

### Deploy en Netlify

1. Conectar repositorio a Netlify
2. Build command: `npm run build`
3. Publish directory: `dist`

### Deploy en GitHub Pages

```bash
npm run build
npm install gh-pages --save-dev

# Agregar a package.json:
"homepage": "https://usuario.github.io/Ejercicio",
"scripts": {
  "deploy": "gh-pages -d dist"
}

npm run deploy
```

---

## 🐛 Troubleshooting

### Error "Cannot GET /"

```bash
# Verificar que Vite está corriendo
npm run dev

# Verificar puerto
# Cambiar en vite.config.js si es necesario
```

### Error de CORS

```javascript
// Verificar configuración de API en .env
VITE_API_URL=http://localhost:8080/api

// Backend debe permitir origen del frontend
```

### Token JWT Expirado

- El interceptor de axios debería redirigir a login automáticamente
- Verificar que el localStorage está almacenando el token correctamente

### Módulo no encontrado

```bash
# Limpiar cache y reinstalar
rm -rf node_modules package-lock.json
npm install
```

### Problemas de Performance

```bash
# Analizar bundle
npm install -D vite-plugin-visualizer
```

---

## 📚 Recursos Útiles

- [React Documentation](https://react.dev)
- [Vite Guide](https://vitejs.dev)
- [React Router Documentation](https://reactrouter.com)
- [Redux Toolkit Documentation](https://redux-toolkit.js.org)
- [Bootstrap Documentation](https://getbootstrap.com)
- [Axios Documentation](https://axios-http.com)

---

## 👨‍💻 Notas del Desarrollo

- Usar componentes funcionales con hooks
- Mantener el estado global en Redux
- Usar Custom Hooks para lógica reutilizable
- Componentes pequeños y reutilizables
- Lazy loading de componentes para optimizar
- Validar inputs en formularios
- Manejo de errores en llamadas API
- Responsive design desde el inicio

---

**Última actualización**: 2026-05-07
