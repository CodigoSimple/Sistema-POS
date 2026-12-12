# AGENTS.md - Sistema POS (Point of Sale)

## genear

responde siempre es españo.

este proyecto intenta ejecutar una pagina web de forma local, como puedes ver ya esta la version de php portable, la version de mariaDB portable.

## Project Overview

PHP 8.2+ POS system with two API implementations sharing a MariaDB database:
- **REST API** (`apis_php/api/`): Custom router, no framework, no Composer, manual `require_once`
- **GraphQL API** (`apis_php/apiGeneralPOS/`): `webonyx/graphql-php` ^15.32, PSR-4 autoloading (`App\` namespace)
- **Frontend** (`frontEnd/sistemaPOSv1.0/`): Compiled Angular SPA (no source)
- **DB** (`mariaDB/`): MariaDB 10.4, schema in `punto_de_venta.sql`
- **Multi-tenant**: Each `sistemas_pos` row is a tenant; all queries filter by `id_sistema_pos`

---

## Build / Lint / Test Commands

**No automated test, lint, or build tooling exists.** No PHPUnit, Pest, ESLint, Prettier, phpcs, or CI/CD.

| Task | Command |
|------|---------|
| Serve REST API | Place `apis_php/api/` in Apache web root → `http://localhost/api/` |
| Serve GraphQL API | `cd apis_php/apiGeneralPOS && composer install`, then Apache → `http://localhost/apiGeneralPOS/index.php` |
| Serve Frontend | Serve `frontEnd/sistemaPOSv1.0/` with any static server |
| GraphQL deps | `cd apis_php/apiGeneralPOS && composer install` |
| Manual test (REST) | `curl http://localhost/api/productos` |
| Manual test (GraphQL) | POST to `http://localhost/apiGeneralPOS/index.php` with `{"query":"..."}` |
| DB import | `mysql -u root -p punto_de_venta < mariaDB/punto_de_venta.sql` |

Test JSON payloads are in `apis_php/api/test_*.json` for cURL/Postman reference.

---

## Code Style Guidelines

### PHP — General (Both APIs)

- `<?php` opening tag only; **no closing tag** in pure PHP files
- UTF-8 encoding, LF line endings, **4-space indentation** (no tabs)
- Class naming: **PascalCase** (`Producto`, `AuthMiddleware`)
- Methods/functions: **camelCase** (`getAll()`, `validarSesion()`)
- Variables: **camelCase** (`$idSistemaPos`, `$producto`, `$precioFinal`)
- Constants: **UPPER_SNAKE_CASE** (`DB_HOST`, `MAX_FILE_SIZE`)
- Error messages in **Spanish** (consistent with existing code)
- Use PHP 8+ typed properties and return types (`PDO $conn`, `: array`, `: array|false`)

### REST API — File Organization

```
api/index.php              # Router: parse URI → dispatch to model → return JSON
api/config/database.php    # PDO connection (MySQL, SQLite fallback)
api/config/cors.php        # CORS allowed origins
api/helpers/response.php   # JSON response functions
api/helpers/auth.php       # Session validation
api/models/*.php           # Data models (no namespace, no autoloader)
```

Require order in `index.php`:
```php
require_once __DIR__ . '/config/database.php';
require_once __DIR__ . '/helpers/response.php';
require_once __DIR__ . '/helpers/auth.php';
require_once __DIR__ . '/models/Modelo.php';
```

### REST API — Response Helpers

Always use helpers from `helpers/response.php`:
```php
ok($data, "Mensaje");                    // HTTP 200
created($data, "Creado");                // HTTP 201
badRequest("Datos inválidos");           // HTTP 400
unauthorized("Se requiere sesión");      // HTTP 401
notFound("No encontrado");               // HTTP 404
response(false, null, "Error", 409);    // HTTP 409 (duplicate / conflict)
```

All call `exit` after sending JSON: `{"success": bool, "data": ..., "message": "..."}`

### REST API — Router Pattern (`index.php`)

```php
// Parse request
$method = $_SERVER['REQUEST_METHOD'];
$uri = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);

// Route
switch (true) {
    case preg_match('/^\/api\/productos$/', $uri) && $method === 'GET':
        $prod = new Producto($conn, validarSesion());
        ok($prod->getAll());
        break;
    // ...
}
```

### REST API — Model Pattern

```php
class Producto {
    private PDO $conn;
    private int $idSistemaPos;

    public function __construct(PDO $conn, int $idSistemaPos) {
        $this->conn = $conn;
        $this->idSistemaPos = $idSistemaPos;
    }

    /** GET /productos */
    public function getAll(): array {
        $sql = "SELECT * FROM productos
                WHERE id_sistema_pos = :id_sistema_pos
                ORDER BY nombre";
        $stmt = $this->conn->prepare($sql);
        $stmt->execute([':id_sistema_pos' => $this->idSistemaPos]);
        return $stmt->fetchAll();
    }

    public function getById(int $id): array|false { ... }
}
```

### GraphQL API — File Organization

```
apiGeneralPOS/
├── index.php                                    # Entry: autoload, env, session, SchemaFactory
├── config.php                                   # Dotenv + session_start
├── .env                                         # DB credentials (never commit)
├── composer.json                                # webonyx/graphql-php, vlucas/phpdotenv
└── src/
    ├── Database.php                             # PDO singleton (GraphQL API)
    ├── GraphQL/
    │   ├── Schema/SchemaFactory.php             # Assembles Query + Mutation types
    │   ├── Schema/Types.php                     # Singleton type registry
    │   ├── Type/*.php                           # GraphQL type definitions
    │   ├── Resolver/*.php                       # Business logic (static methods)
    │   ├── Middleware/AuthMiddleware.php         # Session check
    │   └── Error/ValidationException.php        # Client-safe validation errors
```

### GraphQL API — Resolver Pattern

```php
namespace App\GraphQL\Resolver;

use App\Database;
use App\GraphQL\Middleware\AuthMiddleware;

final class ProductoResolvers
{
    public static function listar($root, array $args, $ctx): array
    {
        $db = Database::getConnection();
        $sistemaId = AuthMiddleware::getId();

        $sql = 'SELECT * FROM productos WHERE id_sistema_pos = ?';
        $params = [$sistemaId];

        if (!empty($args['search'])) {
            $sql .= ' AND nombre LIKE ?';
            $params[] = '%' . $args['search'] . '%';
        }

        $stmt = $db->prepare($sql);
        $stmt->execute($params);
        return $stmt->fetchAll();
    }
}
```

### Database Operations

- Always use **prepared statements** — never interpolate user input into SQL
- REST API: **named parameters** (`:id`, `:nombre`, `:id_sistema_pos`)
- GraphQL API: **positional parameters** (`?`) — both styles coexist
- Fetch mode: `PDO::FETCH_ASSOC`, Error mode: `PDO::ERRMODE_EXCEPTION`
- Return `?array` (null when not found) for single records, `array` for collections
- Transactions for multi-table writes (create product + stock + image + categories + overcosts)

### Error Handling

**REST API**:
```php
try {
    $resultado = $model->metodo($data);
    ok($resultado, "Éxito");
} catch (PDOException $e) {
    $msg = str_contains($e->getMessage(), 'Duplicate entry')
         ? "El registro ya existe"
         : "Error de base de datos";
    response(false, null, $msg, 409);
} catch (Exception $e) {
    badRequest($e->getMessage());
}
```

**GraphQL API** — Use `ValidationException` for validation errors:
```php
throw new ValidationException(
    'Datos inválidos',
    ['codigo' => 'El código del producto ya existe']
);
```

### SQL Conventions

- Tables: **plural snake_case** (`productos`, `categorias`, `stock_productos`)
- PK: `id_{singular}` (`id_producto`, `id_categoria`)
- FK: `id_{referenced_table}` (`id_categoria`, `id_sistema_pos`)
- FK constraint naming: `fk_{abbr}_parent` (`fk_pc_producto`, `fk_pv_venta`)
- Index naming: `idx_{table}_{column}` (`idx_productos_sistema`)
- Unique constraint naming: `uq_{table}_{column}` (`uq_codigo_por_sistema`)

### Image Handling

- JPEG only, max 2MB, auto-resized to 512×512 via GD library
- Stored as BLOB in `productos_imagen` table (1:1 with `productos`)

### Security

- **Authentication**: PHP native sessions (`session_start()`), no JWT
- `AuthMiddleware::check()` (GraphQL) / `validarSesion()` (REST) on every protected endpoint
- All queries/mutations filter by `id_sistema_pos` from session
- CORS: configured in both `config/cors.php` and `index.php` headers
- Input validation on all POST/PUT endpoints

### Documentation Requirement

**Every time you change an API, update its `README.md` concisely.** Include:
- How to use the new/affected query/mutation/endpoint
- What it returns
- Possible error messages

### Key Architectural Rules

1. Always filter by `id_sistema_pos` in every query — never show cross-tenant data
2. Spanish for all user-facing messages and error strings
3. Date format: `YYYY-MM-DD` for DB, `datetime` for timestamps
4. Optional params: use `??` null coalescing (`$input['stock_minimo'] ?? 0`)
5. No frontend Angular source exists — only compiled output in `frontEnd/`
6. Two separate `AGENTS.md`/`AGENT.md` files exist in `apis_php/api/` and `apis_php/apiGeneralPOS/` with API-specific details
7. Full DB schema with all tables, indexes, FK constraints is documented in `apis_php/api/AGENTS.md` and `apis_php/apiGeneralPOS/agents/database.md`
