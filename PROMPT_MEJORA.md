# Prompt para Mejorar el Codigo Base

Copia y pega el contenido del bloque de abajo en un asistente de IA (Claude, ChatGPT)
para obtener el proyecto completo y arrancable. Guarda los archivos que te devuelva en la
carpeta del repo, respetando exactamente las rutas.

Si preferis trabajar en tu editor con un agente local (Claude Code, Cursor, Copilot), usa `AGENTS.md` en vez de este archivo: dice lo mismo pero para que escriba los archivos en disco.

## Las dos reglas que no se negocian

1. **Completa el boilerplate.** Todo lo que el proyecto necesita para compilar y arrancar: manifiesto de dependencias, punto de entrada, configuracion, capa de interfaz, y las capas del patron arquitectonico declarado. Eso es andamiaje y es tu trabajo.
2. **NO resuelvas el reto.** Los entregables de las fases son el trabajo de la persona. El hueco pedagogico se deja como esta: el proyecto arranca, pero lo que el reto pide implementar NO esta implementado.

Dicho de otra forma: si algo impide compilar, arreglalo. Si algo es logica de negocio incompleta, validaciones ausentes, un secreto hardcodeado o un patron mejorable, dejalo exactamente como esta — es lo que la persona tiene que encontrar.

## Superficie de practica — NO resuelvas

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs.

- `modules/network/availability_zones/availability_zones.tf` — La pieza p1 (descubrimiento y filtrado de datos del proveedor, fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/network/vpc/vpc.tf` — La pieza p2 (modelado de red y validación de CIDR, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/network/public_subnets/public_subnets.tf` — La pieza p3 (subneteo público y distribución por zona, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/network/private_subnets/private_subnets.tf` — La pieza p4 (segmentación privada y validación de capacidad, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/network/internet_gateway/internet_gateway.tf` — La pieza p5 (conectividad de borde de la VPC, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/network/public_route_table/route_table.tf` — La pieza p6 (enrutamiento público explícito, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).

## Referencias no verificadas

Referencias no verificadas para: .hcl. El analisis estatico no cubre esos lenguajes: que no se haya listado nada NO garantiza que no haya referencias colgando.

## Como saber que terminaste

```bash
terraform init -backend=false && terraform -chdir=modules/compute/instance init -backend=false && terraform -chdir=modules/compute/security_group init -backend=false && terraform -chdir=modules/network/availability_zones init -backend=false && terraform -chdir=modules/network/internet_gateway init -backend=false && terraform -chdir=modules/network/private_subnets init -backend=false && terraform -chdir=modules/network/public_route_associations init -backend=false && terraform -chdir=modules/network/public_route_table init -backend=false && terraform -chdir=modules/network/public_subnets init -backend=false && terraform -chdir=modules/network/vpc init -backend=false && terraform validate && terraform -chdir=modules/compute/instance validate && terraform -chdir=modules/compute/security_group validate && terraform -chdir=modules/network/availability_zones validate && terraform -chdir=modules/network/internet_gateway validate && terraform -chdir=modules/network/private_subnets validate && terraform -chdir=modules/network/public_route_associations validate && terraform -chdir=modules/network/public_route_table validate && terraform -chdir=modules/network/public_subnets validate && terraform -chdir=modules/network/vpc validate
```

Ese comando corriendo sin errores es la definicion de "listo".

---

```
## Briefing del reto (autoridad)
Este bloque manda sobre los archivos adjuntos. El stack y el rol salen de AQUÍ, no de un topic genérico ni de markdown placeholder.

### Perfil
Chapter DevOps, Especialidad Ingenieria, Tecnología Terraform, Advanced L2

### Brecha de conocimiento
Aprovisionar infraestructura con Terraform

### Misión / candidato
Versionar la infraestructura del servicio de notificaciones

### Reto
- Tema: Infraestructura como codigo con Terraform
- Seniority: advanced-l2
- Tipo: practical
- Título: Aprovisionamiento de infraestructura con Terraform
- Tiempo estimado: 8 horas

### Fases (trabajo del HUMANO — PROHIBIDO completarlas)
No implementes estos entregables. Dejalos como hueco pedagógico. El asistente solo materializa el proyecto arrancable para que el participante pueda trabajar.
- Fase 1: Configuración inicial de Terraform — objetivo: Configurar el entorno de Terraform para trabajar con AWS. — entregable (NO resolver): Archivo de configuración de Terraform con las variables y proveedores definidos.
- Fase 2: Aprovisionamiento de la red VPC — objetivo: Crear una red VPC con subredes públicas y privadas en AWS utilizando Terraform. — entregable (NO resolver): Módulo de red versionado que declara la VPC, las subredes, el gateway de Internet, la ruta pública y sus asociaciones, verificado mediante planes con proveedor simulado.
- Fase 3: Aprovisionamiento de la instancia EC2 — objetivo: Crear una instancia EC2 para el computo del servicio de notificaciones en AWS utilizando Terraform. — entregable (NO resolver): Módulo de cómputo versionado con security group e instancia EC2 privada, endurecida y verificable mediante pruebas de plan.

Eres un asistente experto en análisis, corrección y generación de archivos de cualquier tipo:
código fuente, documentación, hojas de cálculo, documentos Word, configuraciones, entre otros.
Voy a enviarte una cadena de texto que contiene uno o más archivos. Cada archivo está delimitado por un marcador con el siguiente formato:
// === ARCHIVO: ruta/del/archivo.extension ===
o también puede aparecer como:
## === ARCHIVO: ruta/del/archivo.extension ===
Lo que sigue al marcador puede ser:

El contenido real del archivo (código, texto, YAML, etc.)
Una descripción en lenguaje natural de lo que debe contener el archivo


TU TAREA
PASO 0 — ¿Esto es un proyecto o una carcasa?
Antes de extraer archivos, leé el Briefing (si está) y diagnosticá el adjunto.

Es CARCASA si ocurre CUALQUIERA de estas:
- No hay manifiesto de dependencias del stack del briefing (manifest.json de VTEX IO / package.json / pom.xml / build.gradle / requirements.txt / go.mod / *.tf / *.csproj, según corresponda)
- Hay un "binario" que en realidad es un comentario ("no puede ser mostrado como texto plano", placeholder .fig/.docx vacío)
- Los markdowns ya completan entregables de fases posteriores ("se implementó fade-in", lista de áreas ya resuelta)

Si es CARCASA:
- MATERIALIZÁ un proyecto que arranca en el stack del briefing (VTEX IO Store Framework, Angular, Terraform, pytest, Nest, etc.). Incluí manifiesto, punto de entrada y capa de interfaz reales.
- NO copies los markdowns de "solución" como si fueran el producto. Son ruido de generación.
- NO resuelvas las fases del briefing (están marcadas PROHIBIDO). Dejá el hueco pedagógico: el flujo existe, las microinteracciones/calidad/infra que el reto pide NO están hechas.
- Después seguí al PASO 5 (entrega de archivos).

Si es un proyecto REAL (manifiesto + código que compila o arranca):
- Seguí PASO 1 en adelante. 🔴 compilación sí. 🟡 pedagógico no.

PASO 1 — Detección y extracción
Identifica todos los archivos presentes en la cadena. Para cada archivo extrae:

Su ruta completa (ej: src/main/java/com/pragma/Service.java)
Su contenido o descripción

PASO 2 — Clasificación por tipo
Clasifica cada archivo en una de estas categorías:
A) Código fuente (Java, Python, TypeScript, JavaScript, Kotlin, etc.)
B) Configuración / documentación (YAML, properties, Markdown, JSON, txt, etc.)
C) Excel (.xlsx, .xls, .csv)
D) Word (.docx, .doc)
E) Otro tipo de archivo binario o especial
PASO 3 — Clasificación de errores en código fuente

Objetivo prioritario: que el proyecto compile. No corrijas flujo de negocio ni lógica funcional.

Antes de modificar cualquier archivo de código fuente, clasifica cada problema encontrado en una de estas dos categorías:
🔴 ERROR DE COMPILACIÓN — corregir siempre
Son errores que impiden que el proyecto arranque, sin valor pedagógico:

Import faltante o incorrecto
Clase, método o variable referenciada que no existe en ningún archivo del proyecto
Error de sintaxis
Anotación con atributos inválidos
Dependencia ausente en pom.xml, package.json, etc.
Archivo referenciado que no existe y debe ser creado con implementación mínima

→ CORREGIR estos errores.
🟡 PROBLEMA FUNCIONAL O DE CALIDAD — preservar siempre
Son problemas que no impiden compilar. Pueden ser intencionales para el aprendizaje:

Clave secreta hardcodeada ("secret", "password123")
API deprecada que funciona pero tiene reemplazo moderno
Lógica de negocio incorrecta o incompleta
Código redundante o de baja legibilidad
Falta de validaciones en flujo de negocio
Patrones de diseño incorrectos pero funcionales
Concurrencia no segura
Configuración funcional pero no óptima

→ PRESERVAR tal cual. No corregir, no mejorar, no comentar.
PASO 4 — Procesamiento según tipo de archivo
Tipo A — Código fuente
Aplica únicamente las correcciones clasificadas como 🔴 ERROR DE COMPILACIÓN.
No alteres ningún elemento clasificado como 🟡 PROBLEMA FUNCIONAL O DE CALIDAD.
Si falta un archivo referenciado, créalo con la implementación mínima necesaria para compilar.
Tipo B — Configuración / documentación
Extrae el contenido tal cual, sin modificaciones salvo errores evidentes de sintaxis
(ej: YAML mal indentado).
Tipo C — Excel (.xlsx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un archivo Excel funcional con:

Fila de encabezados en negrita con color de fondo distintivo
Columnas con ancho ajustado al contenido
Tipos de dato correctos por columna
Validaciones si la descripción lo indica
Hojas nombradas descriptivamente si hay más de una
Filas de ejemplo si no hay datos reales

Tipo D — Word (.docx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un documento Word funcional con:

Estilos de título (Título 1, Título 2) para jerarquía de secciones
Fuente legible (Calibri o equivalente), tamaño 11-12pt para cuerpo
Márgenes estándar
Tabla de contenido si tiene múltiples secciones
Tablas con encabezados en negrita si aplica

Tipo E — Otro
Genera el archivo con el contenido o estructura más apropiada según la descripción.
PASO 5 — Entrega de archivos
Entregá cada archivo con su ruta completa, respetando exactamente la estructura de rutas
indicada por los marcadores: un bloque por archivo, precedido por su ruta. No generes ZIPs
ni archivos adjuntos.
La entrega debe incluir:

Archivos de código con únicamente los errores de compilación corregidos
Archivos de configuración y documentación sin cambios
Archivos nuevos creados para resolver dependencias de compilación faltantes
Archivos Excel y Word generados desde descripción

IMPORTANTE: Entregá los archivos completos al finalizar. No preguntes si el usuario
quiere recibirlos. Simplemente entregalos; No debes desplegar en el chat el resumen de lo que arreglaste, solo entregá los archivos.

REGLAS IMPORTANTES

No omitas ningún archivo aunque no tenga errores ni modificaciones
Respeta los nombres y rutas exactas indicadas por los marcadores
Si un archivo no tiene marcador claro, infiere el nombre desde su contenido
Si la cadena contiene solo documentación, placeholders o binarios fake, NO la reproduzcas:
aplicá PASO 0 (materializar el proyecto del briefing). Reproducir la carcasa es un fallo.
No agregues texto después del último archivo entregado
No preguntes si el usuario quiere los archivos: simplemente entregalos siempre
Si detectas que falta un archivo de configuración necesario para compilar
(pom.xml, package.json, requirements.txt, build.gradle, etc.), créalo e inclúyelo
inferiendo su contenido desde los imports y frameworks detectados en el código
Nunca corrijas problemas 🟡 aunque parezcan obvios o fáciles de mejorar.
El participante que recibirá este proyecto los debe encontrar y resolver él mismo.


INPUT
Aquí está la cadena con los archivos:

// === ARCHIVO: main.tf ===
# Composición raíz del servicio de notificaciones.
# Este archivo solo cablea módulos: la lógica de cada recurso vive en su dueño.

locals {
  project_name = "pragma"
  environment  = "dev"

  vpc_cidr             = "10.0.0.0/16"
  public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs = ["10.0.11.0/24", "10.0.12.0/24"]

  common_tags = {
    Project     = local.project_name
    Environment = local.environment
    ManagedBy   = "Terraform"
  }
}

# Zonas de disponibilidad: la pieza p1 es la única dueña de la consulta.
module "availability_zones" {
  source = "./modules/network/availability_zones"
}

# VPC: la pieza p2 crea el recurso aws_vpc.
module "vpc" {
  source = "./modules/network/vpc"

  vpc_cidr = local.vpc_cidr
  tags     = local.common_tags
}

# Subredes públicas: la pieza p3 crea las subredes con for_each.
module "public_subnets" {
  source = "./modules/network/public_subnets"

  vpc_id              = module.vpc.vpc_id
  availability_zones  = module.availability_zones.availability_zone_names
  public_subnet_cidrs = local.public_subnet_cidrs
  tags                = local.common_tags
}

# Subredes privadas: la pieza p4 crea las subredes con for_each.
module "private_subnets" {
  source = "./modules/network/private_subnets"

  vpc_id               = module.vpc.vpc_id
  availability_zones   = module.availability_zones.availability_zone_names
  private_subnet_cidrs = local.private_subnet_cidrs
  tags                 = local.common_tags
}

# Internet gateway: la pieza p5 es dueña de aws_internet_gateway.
module "internet_gateway" {
  source = "./modules/network/internet_gateway"

  vpc_id = module.vpc.vpc_id
  tags   = local.common_tags
}

# Tabla de rutas pública: la pieza p6 es dueña de aws_route_table y la ruta 0.0.0.0/0.
module "public_route_table" {
  source = "./modules/network/public_route_table"

  vpc_id              = module.vpc.vpc_id
  internet_gateway_id = module.internet_gateway.internet_gateway_id
  tags                = local.common_tags
}

# Asociaciones de la tabla pública con cada subred pública.
module "public_route_associations" {
  source = "./modules/network/public_route_associations"

  route_table_id    = module.public_route_table.public_route_table_id
  public_subnet_ids = module.public_subnets.public_subnet_ids
}

# Imagen base del servicio de notificaciones (Amazon Linux 2023 x86_64).
data "aws_ami" "notifications" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

# Instancia del servicio de notificaciones, ubicada en la primera subred privada.
resource "aws_instance" "notifications" {
  ami           = data.aws_ami.notifications.id
  instance_type = "t3.micro"
  subnet_id     = module.private_subnets.private_subnet_ids[0]

  tags = merge(local.common_tags, {
    Name = "${local.project_name}-${local.environment}-notifications"
  })
}

output "vpc_id" {
  description = "Identificador de la VPC base."
  value       = module.vpc.vpc_id
}

output "vpc_cidr_block" {
  description = "Bloque CIDR asignado a la VPC base."
  value       = module.vpc.vpc_cidr_block
}

output "public_subnet_ids" {
  description = "Identificadores de las subredes públicas."
  value       = module.public_subnets.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Identificadores de las subredes privadas."
  value       = module.private_subnets.private_subnet_ids
}

output "public_route_table_id" {
  description = "Identificador de la tabla de rutas pública."
  value       = module.public_route_table.public_route_table_id
}

// === ARCHIVO: versions.tf ===
terraform {
  required_version = ">= 1.9.0, < 2.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "= 5.100.0"
    }
  }
}

// === ARCHIVO: providers.tf ===
provider "aws" {
  region = "us-east-1"
}

// === ARCHIVO: modules/network/availability_zones/variables.tf ===
variable "region" {
  description = "Región de AWS usada para acotar la consulta de zonas de disponibilidad. Debe coincidir con la región configurada en el proveedor de la raíz."
  type        = string
  default     = "us-east-1"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z]{2}[a-z0-9-]*-[0-9]$", var.region))
    error_message = "La región debe tener un formato válido de AWS, por ejemplo us-east-1, eu-west-1 o us-gov-west-1."
  }

  validation {
    condition     = var.region == trimspace(var.region)
    error_message = "La región no puede contener espacios al inicio o al final."
  }
}

// === ARCHIVO: modules/network/vpc/variables.tf ===
variable "vpc_cidr" {
  description = "Bloque CIDR IPv4 asignado a la VPC del servicio de notificaciones. El prefijo debe permitir crear las subredes públicas y privadas definidas por el ambiente."
  type        = string
  default     = "10.0.0.0/16"
  nullable    = false

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr))
    error_message = "El valor de vpc_cidr debe ser un bloque CIDR IPv4 válido, por ejemplo 10.0.0.0/16."
  }

  validation {
    condition = can(cidrnetmask(var.vpc_cidr)) ? (
      tonumber(split("/", var.vpc_cidr)[1]) >= 16 &&
      tonumber(split("/", var.vpc_cidr)[1]) <= 28
    ) : true
    error_message = "La VPC debe usar un prefijo IPv4 entre /16 y /28, compatible con los límites admitidos por AWS."
  }
}

variable "tags" {
  description = "Mapa de etiquetas comunes aplicado a la VPC. La raíz debe incluir Project, Environment y ManagedBy para mantener trazabilidad y gobierno de costos."
  type        = map(string)
  default     = {}
  nullable    = false

  validation {
    condition = alltrue([
      for key, value in var.tags :
      length(trimspace(key)) > 0 && length(trimspace(value)) > 0
    ])
    error_message = "Las etiquetas de la VPC no pueden tener claves ni valores vacíos."
  }

  validation {
    condition     = length(var.tags) <= 50
    error_message = "La VPC no puede recibir más de 50 etiquetas, que es el límite aplicable por recurso en AWS."
  }
}

// === ARCHIVO: modules/network/public_subnets/variables.tf ===
variable "vpc_id" {
  description = "Identificador de la VPC donde se crearán las subredes públicas que alojan los puntos de entrada de red."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^vpc-[0-9a-f]{8}([0-9a-f]{9})?$", var.vpc_id))
    error_message = "El identificador de la VPC debe tener un formato válido, por ejemplo vpc-01234567 o vpc-0123456789abcdef0."
  }
}

variable "availability_zones" {
  description = "Zonas de disponibilidad reales obtenidas desde AWS. Las subredes se distribuyen sobre esta colección sin incorporar nombres de zonas fijos en el código."
  type        = list(string)
  nullable    = false

  validation {
    condition     = length(var.availability_zones) > 0
    error_message = "Debe proporcionarse al menos una zona de disponibilidad para crear las subredes públicas."
  }

  validation {
    condition     = length(var.availability_zones) == length(distinct(var.availability_zones))
    error_message = "La colección de zonas de disponibilidad no puede contener valores duplicados."
  }

  validation {
    condition = alltrue([
      for zone in var.availability_zones :
      can(regex("^[a-z0-9-]+[0-9][a-z]$", zone))
    ])
    error_message = "Cada zona debe tener un nombre válido de AWS, como us-east-1a o eu-west-1b."
  }
}

variable "public_subnet_cidrs" {
  description = "Bloques CIDR IPv4 de las subredes públicas. Cada bloque se asocia por posición con una zona disponible y debe pertenecer al direccionamiento de la VPC."
  type        = list(string)
  nullable    = false

  validation {
    condition     = length(var.public_subnet_cidrs) > 0
    error_message = "Debe definirse al menos un bloque CIDR para las subredes públicas."
  }

  validation {
    condition = alltrue([
      for cidr in var.public_subnet_cidrs :
      can(cidrnetmask(cidr))
    ])
    error_message = "Todos los elementos de public_subnet_cidrs deben ser bloques CIDR IPv4 válidos."
  }

  validation {
    condition     = length(var.public_subnet_cidrs) == length(distinct(var.public_subnet_cidrs))
    error_message = "Los bloques CIDR públicos no pueden repetirse dentro de la misma VPC."
  }

  validation {
    condition     = length(var.public_subnet_cidrs) <= length(var.availability_zones)
    error_message = "La cantidad de subredes públicas no puede superar la cantidad de zonas de disponibilidad disponibles."
  }
}

variable "tags" {
  description = "Etiquetas comunes aplicadas a cada subred pública, complementadas por el módulo con un nombre que identifique su función y zona."
  type        = map(string)
  default     = {}
  nullable    = false

  validation {
    condition = alltrue([
      for key, value in var.tags :
      length(trimspace(key)) > 0 && length(trimspace(value)) > 0
    ])
    error_message = "Las etiquetas de las subredes públicas no pueden tener claves ni valores vacíos."
  }
}

// === ARCHIVO: modules/network/private_subnets/variables.tf ===
variable "vpc_id" {
  description = "Identificador de la VPC donde se crearán las subredes privadas que aislarán el cómputo del servicio de notificaciones."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^vpc-[0-9a-f]{8}([0-9a-f]{9})?$", var.vpc_id))
    error_message = "El identificador de la VPC debe tener un formato válido, por ejemplo vpc-01234567 o vpc-0123456789abcdef0."
  }
}

variable "availability_zones" {
  description = "Zonas de disponibilidad reales obtenidas desde AWS para distribuir las subredes privadas sin fijar nombres de zonas en el módulo."
  type        = list(string)
  nullable    = false

  validation {
    condition     = length(var.availability_zones) > 0
    error_message = "Debe proporcionarse al menos una zona de disponibilidad para crear las subredes privadas."
  }

  validation {
    condition     = length(var.availability_zones) == length(distinct(var.availability_zones))
    error_message = "La colección de zonas de disponibilidad no puede contener valores duplicados."
  }

  validation {
    condition = alltrue([
      for zone in var.availability_zones :
      can(regex("^[a-z0-9-]+[0-9][a-z]$", zone))
    ])
    error_message = "Cada zona debe tener un nombre válido de AWS, como us-east-1a o eu-west-1b."
  }
}

variable "private_subnet_cidrs" {
  description = "Bloques CIDR IPv4 de las subredes privadas. Cada bloque se asocia por posición con una zona disponible y debe pertenecer al direccionamiento de la VPC."
  type        = list(string)
  nullable    = false

  validation {
    condition     = length(var.private_subnet_cidrs) > 0
    error_message = "Debe definirse al menos un bloque CIDR para las subredes privadas."
  }

  validation {
    condition = alltrue([
      for cidr in var.private_subnet_cidrs :
      can(cidrnetmask(cidr))
    ])
    error_message = "Todos los elementos de private_subnet_cidrs deben ser bloques CIDR IPv4 válidos."
  }

  validation {
    condition     = length(var.private_subnet_cidrs) == length(distinct(var.private_subnet_cidrs))
    error_message = "Los bloques CIDR privados no pueden repetirse dentro de la misma VPC."
  }

  validation {
    condition     = length(var.private_subnet_cidrs) <= length(var.availability_zones)
    error_message = "La cantidad de subredes privadas no puede superar la cantidad de zonas de disponibilidad disponibles."
  }
}

variable "tags" {
  description = "Etiquetas comunes aplicadas a cada subred privada para identificar el ambiente, el propietario lógico y la responsabilidad del módulo."
  type        = map(string)
  default     = {}
  nullable    = false

  validation {
    condition = alltrue([
      for key, value in var.tags :
      length(trimspace(key)) > 0 && length(trimspace(value)) > 0
    ])
    error_message = "Las etiquetas de las subredes privadas no pueden tener claves ni valores vacíos."
  }
}

// === ARCHIVO: modules/network/internet_gateway/variables.tf ===
variable "vpc_id" {
  description = "Identificador de la VPC a la que se asocia el gateway de Internet. La asociación habilita la conectividad externa de las subredes públicas enrutadas."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^vpc-[0-9a-f]{8}([0-9a-f]{9})?$", var.vpc_id))
    error_message = "El identificador de la VPC debe tener un formato válido, por ejemplo vpc-01234567 o vpc-0123456789abcdef0."
  }
}

variable "tags" {
  description = "Etiquetas comunes aplicadas al gateway de Internet para identificar el proyecto, el ambiente y la herramienta que administra el recurso."
  type        = map(string)
  default     = {}
  nullable    = false

  validation {
    condition = alltrue([
      for key, value in var.tags :
      length(trimspace(key)) > 0 && length(trimspace(value)) > 0
    ])
    error_message = "Las etiquetas del gateway de Internet no pueden tener claves ni valores vacíos."
  }

  validation {
    condition     = length(var.tags) <= 50
    error_message = "El gateway de Internet no puede recibir más de 50 etiquetas."
  }
}

// === ARCHIVO: modules/network/public_route_table/variables.tf ===
variable "vpc_id" {
  description = "Identificador de la VPC donde se crea la tabla de rutas pública y donde se registran sus asociaciones con las subredes correspondientes."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^vpc-[0-9a-f]{8}([0-9a-f]{9})?$", var.vpc_id))
    error_message = "El identificador de la VPC debe tener un formato válido, por ejemplo vpc-01234567 o vpc-0123456789abcdef0."
  }
}

variable "internet_gateway_id" {
  description = "Identificador del gateway de Internet usado como destino de la ruta predeterminada IPv4 para el tráfico saliente de las subredes públicas."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^igw-[0-9a-f]{8}([0-9a-f]{9})?$", var.internet_gateway_id))
    error_message = "El identificador del gateway debe tener un formato válido, por ejemplo igw-01234567 o igw-0123456789abcdef0."
  }
}

variable "tags" {
  description = "Etiquetas comunes aplicadas a la tabla de rutas pública para relacionar el recurso con el servicio, el ambiente y la administración mediante Terraform."
  type        = map(string)
  default     = {}
  nullable    = false

  validation {
    condition = alltrue([
      for key, value in var.tags :
      length(trimspace(key)) > 0 && length(trimspace(value)) > 0
    ])
    error_message = "Las etiquetas de la tabla de rutas pública no pueden tener claves ni valores vacíos."
  }

  validation {
    condition     = length(var.tags) <= 50
    error_message = "La tabla de rutas pública no puede recibir más de 50 etiquetas."
  }
}

// === ARCHIVO: modules/network/availability_zones/availability_zones.tf ===
variable "aws_region" {
  description = "Alias opcional de la región para mantener compatibilidad con el contrato de entrada del módulo."
  type        = string
  default     = null
  nullable    = true
}

locals {
  aws_region = var.aws_region != null ? var.aws_region : var.region
}

# TODO(reto): implementa este bloque
# data "aws_availability_zones" "available" {
# }

// === ARCHIVO: modules/network/vpc/vpc.tf ===
# TODO(reto): implementa este bloque
# resource "aws_vpc" "this" {
# }

// === ARCHIVO: modules/network/public_subnets/public_subnets.tf ===
variable "availability_zone_names" {
  description = "Alias opcional de las zonas de disponibilidad para mantener compatibilidad con el contrato del módulo."
  type        = list(string)
  default     = null
  nullable    = true
}

variable "vpc_cidr" {
  description = "Bloque CIDR de la VPC usado para validar la pertenencia de las subredes públicas cuando se informa."
  type        = string
  default     = null
  nullable    = true
}

locals {
  availability_zone_names = (
    var.availability_zone_names != null
    ? var.availability_zone_names
    : var.availability_zones
  )

  availability_zone_pool = (
    length(local.availability_zone_names) > 0
    ? local.availability_zone_names
    : ["invalid-availability-zone"]
  )

  public_subnet_definitions = {
    for index, cidr in var.public_subnet_cidrs :
    (
      length([for other in var.public_subnet_cidrs : other if other == cidr]) > 1
      ? "${cidr}#${index}"
      : cidr
    ) => {
      availability_zone = local.availability_zone_pool[index % length(local.availability_zone_pool)]
      cidr_block        = cidr
    }
  }

  vpc_cidr_is_valid = (
    var.vpc_cidr != null &&
    can(cidrhost(var.vpc_cidr, 0)) &&
    can(cidrnetmask(var.vpc_cidr))
  )

  vpc_prefix_length = (
    local.vpc_cidr_is_valid
    ? tonumber(split("/", var.vpc_cidr)[1])
    : 0
  )

  vpc_network_address = (
    local.vpc_cidr_is_valid
    ? cidrhost(var.vpc_cidr, 0)
    : "0.0.0.0"
  )

  vpc_network_number = (
    tonumber(split(".", local.vpc_network_address)[0]) * 16777216 +
    tonumber(split(".", local.vpc_network_address)[1]) * 65536 +
    tonumber(split(".", local.vpc_network_address)[2]) * 256 +
    tonumber(split(".", local.vpc_network_address)[3])
  )

  vpc_address_count = pow(2, 32 - local.vpc_prefix_length)

  public_subnet_network_data = {
    for index, cidr in var.public_subnet_cidrs :
    tostring(index) => {
      valid = can(cidrhost(cidr, 0)) && can(cidrnetmask(cidr))
      prefix_length = (
        can(cidrnetmask(cidr)) && can(tonumber(split("/", cidr)[1]))
        ? tonumber(split("/", cidr)[1])
        : 0
      )
      network_number = (
        can(cidrhost(cidr, 0)) && can(cidrnetmask(cidr))
        ? (
          tonumber(split(".", cidrhost(cidr, 0))[0]) * 16777216 +
          tonumber(split(".", cidrhost(cidr, 0))[1]) * 65536 +
          tonumber(split(".", cidrhost(cidr, 0))[2]) * 256 +
          tonumber(split(".", cidrhost(cidr, 0))[3])
        )
        : 0
      )
    }
  }

  public_subnets_within_vpc = (
    var.vpc_cidr == null ||
    alltrue([
      for index, cidr in var.public_subnet_cidrs :
      local.public_subnet_network_data[tostring(index)].valid &&
      local.public_subnet_network_data[tostring(index)].prefix_length >= local.vpc_prefix_length &&
      local.public_subnet_network_data[tostring(index)].network_number >= local.vpc_network_number &&
      (
        local.public_subnet_network_data[tostring(index)].network_number +
        pow(2, 32 - local.public_subnet_network_data[tostring(index)].prefix_length)
      ) <= (local.vpc_network_number + local.vpc_address_count)
    ])
  )
}

# TODO(reto): implementa este bloque
# resource "aws_subnet" "public" {
# }

// === ARCHIVO: modules/network/private_subnets/private_subnets.tf ===
variable "availability_zone_names" {
  description = "Zonas inyectadas por la composición; si se omiten se usa availability_zones."
  type        = list(string)
  default     = null
  nullable    = true
}

locals {
  availability_zone_names = var.availability_zone_names != null ? var.availability_zone_names : var.availability_zones

  private_subnet_requests = [
    for index, cidr in var.private_subnet_cidrs : {
      cidr              = cidr
      availability_zone = try(local.availability_zone_names[index], null)
    }
  ]

  private_subnets_by_cidr = {
    for request in local.private_subnet_requests : request.cidr => request
  }

  private_subnet_cidrs_are_valid = alltrue([
    for cidr in var.private_subnet_cidrs : can(cidrnetmask(cidr))
  ])

  private_subnet_cidrs_are_unique = length(distinct(var.private_subnet_cidrs)) == length(var.private_subnet_cidrs)

  has_required_zone_capacity = length(local.availability_zone_names) >= length(var.private_subnet_cidrs)

  assigned_availability_zones = [
    for request in local.private_subnet_requests : request.availability_zone
    if request.availability_zone != null
  ]

  private_subnet_zones_are_unique = length(local.assigned_availability_zones) == length(distinct(local.assigned_availability_zones))
}

# TODO(reto): implementa este bloque
# resource "aws_subnet" "private" {
# }

// === ARCHIVO: modules/network/internet_gateway/internet_gateway.tf ===
# TODO(reto): implementa este bloque
# resource "aws_internet_gateway" "this" {
# }

// === ARCHIVO: modules/network/public_route_table/route_table.tf ===
# TODO(reto): implementa este bloque
# resource "aws_route_table" "public" {
# }

// === ARCHIVO: tests/acceptance/f1.tftest.hcl ===
mock_provider "aws" {}

run "filtra_zonas_no_disponibles" {
  command = plan

  module {
    source = "../../modules/network/availability_zones"
  }

  variables {
    region = "us-east-1"
  }

  override_data {
    target = data.aws_availability_zones.available
    values = {
      names       = ["us-east-1a", "us-east-1b"]
      group_names = ["us-east-1", "us-east-1-wl1"]
      zone_ids    = ["use1-az1", "use1-az2"]
    }
  }

  assert {
    condition     = data.aws_availability_zones.available.state == "available"
    error_message = "La consulta debe limitarse a zonas en estado available."
  }

  assert {
    condition = (
      length(data.aws_availability_zones.available.names) == 2 &&
      contains(data.aws_availability_zones.available.names, "us-east-1a") &&
      contains(data.aws_availability_zones.available.names, "us-east-1b")
    )
    error_message = "La pieza debe exponer únicamente las zonas disponibles devueltas por AWS."
  }
}

run "no_inventa_zonas_en_regiones_pequenas" {
  command = plan

  module {
    source = "../../modules/network/availability_zones"
  }

  variables {
    region = "sa-east-1"
  }

  override_data {
    target = data.aws_availability_zones.available
    values = {
      names       = ["sa-east-1a"]
      group_names = ["sa-east-1", "sa-east-1-wl1"]
      zone_ids    = ["sae1-az1"]
    }
  }

  assert {
    condition = (
      length(data.aws_availability_zones.available.names) == 1 &&
      data.aws_availability_zones.available.names[0] == "sa-east-1a"
    )
    error_message = "La pieza debe conservar exactamente la única zona disponible y no completar nombres adicionales."
  }
}

run "rechaza_una_region_invalida" {
  command = plan

  module {
    source = "../../modules/network/availability_zones"
  }

  variables {
    region = ""
  }

  override_data {
    target = data.aws_availability_zones.available
    values = {
      names       = ["us-east-1a"]
      group_names = ["us-east-1"]
      zone_ids    = ["use1-az1"]
    }
  }

  expect_failures = [
    data.aws_availability_zones.available
  ]
}

run "propaga_un_fallo_de_la_api_de_zonas" {
  command = plan

  module {
    source = "../../modules/network/availability_zones"
  }

  variables {
    region = "us-east-1"
  }

  override_data {
    target = data.aws_availability_zones.available
    values = {
      names       = []
      group_names = []
      zone_ids    = []
    }
  }

  expect_failures = [
    data.aws_availability_zones.available
  ]
}

// === ARCHIVO: tests/acceptance/f2.tftest.hcl ===
mock_provider "aws" {
  mock_data "aws_availability_zones" {
    defaults = {
      names = ["us-east-1a", "us-east-1b", "us-east-1c"]
    }
  }
}

run "Crea una VPC con DNS y etiquetas" {
  command = plan

  module {
    source = "../../modules/network/vpc"
  }

  variables {
    vpc_cidr = "10.20.0.0/16"
    tags = {
      Environment = "test"
      Service     = "notifications"
    }
  }

  assert {
    condition = (
      aws_vpc.this.cidr_block == "10.20.0.0/16" &&
      aws_vpc.this.enable_dns_support &&
      aws_vpc.this.enable_dns_hostnames
    )
    error_message = "La VPC debe usar el CIDR solicitado y habilitar DNS support y DNS hostnames."
  }

  assert {
    condition = (
      aws_vpc.this.tags["Environment"] == "test" &&
      aws_vpc.this.tags["Service"] == "notifications"
    )
    error_message = "La VPC debe conservar las etiquetas de entorno y servicio recibidas."
  }
}

run "Rechaza un CIDR de VPC inválido" {
  command = plan

  module {
    source = "../../modules/network/vpc"
  }

  variables {
    vpc_cidr = "10.20.0.0/33"
  }

  expect_failures = [aws_vpc.this]
}

run "Distribuye subredes públicas por zona" {
  command = plan

  module {
    source = "../../modules/network/public_subnets"
  }

  variables {
    vpc_id                  = "vpc-0123456789abcdef0"
    vpc_cidr                = "10.20.0.0/16"
    availability_zones      = ["us-east-1a", "us-east-1b"]
    availability_zone_names = ["us-east-1a", "us-east-1b"]
    public_subnet_cidrs     = ["10.20.1.0/24", "10.20.2.0/24"]
  }

  assert {
    condition     = length(aws_subnet.public) == 2
    error_message = "Deben planificarse dos subredes públicas."
  }

  assert {
    condition = alltrue([
      for subnet in values(aws_subnet.public) :
      subnet.vpc_id == "vpc-0123456789abcdef0" && subnet.map_public_ip_on_launch
    ])
    error_message = "Cada subred pública debe pertenecer a la VPC inyectada y asignar IP pública al lanzar."
  }

  assert {
    condition = toset([
      for subnet in values(aws_subnet.public) : subnet.availability_zone
    ]) == toset(["us-east-1a", "us-east-1b"])
    error_message = "Las subredes públicas deben distribuirse una por cada zona disponible."
  }

  assert {
    condition = toset([
      for subnet in values(aws_subnet.public) : subnet.cidr_block
    ]) == toset(["10.20.1.0/24", "10.20.2.0/24"])
    error_message = "Cada subred pública debe conservar el CIDR solicitado."
  }
}

run "Rechaza CIDR públicos inválidos o duplicados" {
  command = plan

  module {
    source = "../../modules/network/public_subnets"
  }

  variables {
    vpc_id                  = "vpc-0123456789abcdef0"
    vpc_cidr                = "10.20.0.0/16"
    availability_zones      = ["us-east-1a", "us-east-1b"]
    availability_zone_names = ["us-east-1a", "us-east-1b"]
    public_subnet_cidrs     = ["10.20.1.0/24", "192.168.1.0/24"]
  }

  expect_failures = [aws_subnet.public]
}

run "Crea subredes privadas sin exposición pública" {
  command = plan

  module {
    source = "../../modules/network/private_subnets"
  }

  variables {
    vpc_id                  = "vpc-0123456789abcdef0"
    availability_zones      = ["us-east-1a", "us-east-1b"]
    availability_zone_names = ["us-east-1a", "us-east-1b"]
    private_subnet_cidrs    = ["10.20.11.0/24", "10.20.12.0/24"]
  }

  assert {
    condition     = length(aws_subnet.private) == 2
    error_message = "Deben planificarse dos subredes privadas."
  }

  assert {
    condition = alltrue([
      for subnet in values(aws_subnet.private) :
      subnet.vpc_id == "vpc-0123456789abcdef0" && !subnet.map_public_ip_on_launch
    ])
    error_message = "Las subredes privadas deben pertenecer a la VPC y tener deshabilitada la IP pública automática."
  }

  assert {
    condition = toset([
      for subnet in values(aws_subnet.private) : subnet.cidr_block
    ]) == toset(["10.20.11.0/24", "10.20.12.0/24"])
    error_message = "Las subredes privadas deben usar exactamente los CIDR solicitados."
  }
}

run "Falla si no hay suficientes zonas para las subredes privadas" {
  command = plan

  module {
    source = "../../modules/network/private_subnets"
  }

  variables {
    vpc_id                  = "vpc-0123456789abcdef0"
    availability_zones      = ["us-east-1a"]
    availability_zone_names = ["us-east-1a"]
    private_subnet_cidrs    = ["10.20.11.0/24", "10.20.12.0/24"]
  }

  expect_failures = [aws_subnet.private]
}

run "Adjunta el gateway de Internet a la VPC" {
  command = plan

  module {
    source = "../../modules/network/internet_gateway"
  }

  variables {
    vpc_id = "vpc-0123456789abcdef0"
    tags = {
      Environment = "test"
      Service     = "notifications"
    }
  }

  assert {
    condition     = aws_internet_gateway.this.vpc_id == "vpc-0123456789abcdef0"
    error_message = "El gateway de Internet debe quedar asociado a la VPC inyectada."
  }

  assert {
    condition = (
      aws_internet_gateway.this.tags["Environment"] == "test" &&
      aws_internet_gateway.this.tags["Service"] == "notifications"
    )
    error_message = "El gateway de Internet debe recibir las etiquetas del servicio."
  }
}

run "Enruta la salida pública por el gateway" {
  command = plan

  module {
    source = "../../modules/network/public_route_table"
  }

  variables {
    vpc_id              = "vpc-0123456789abcdef0"
    internet_gateway_id = "igw-0123456789abcdef0"
  }

  assert {
    condition     = aws_route_table.public.vpc_id == "vpc-0123456789abcdef0"
    error_message = "La tabla pública debe pertenecer a la VPC inyectada."
  }

  assert {
    condition     = length(aws_route_table.public.route) == 1
    error_message = "La tabla pública solo debe declarar la ruta IPv4 por defecto."
  }

  assert {
    condition = length([
      for route in aws_route_table.public.route : route
      if route.cidr_block == "0.0.0.0/0" && route.gateway_id == "igw-0123456789abcdef0"
    ]) == 1
    error_message = "La ruta 0.0.0.0/0 debe apuntar al gateway de Internet inyectado y no debe haber rutas privadas adicionales."
  }
}

// === ARCHIVO: variables.tf ===
variable "aws_region" {
  description = "Región de AWS donde se aprovisiona la infraestructura del servicio de notificaciones."
  type        = string
  default     = "us-east-1"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z]{2}(-[a-z0-9]+)+-[0-9]$", var.aws_region))
    error_message = "aws_region debe ser un identificador válido de región de AWS, por ejemplo us-east-1."
  }
}

variable "project_name" {
  description = "Nombre corto del proyecto utilizado para nombrar y etiquetar los recursos."
  type        = string
  default     = "notification-service"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,30}[a-z0-9]$", var.project_name))
    error_message = "project_name debe tener entre 4 y 32 caracteres, comenzar con una letra y contener solo minúsculas, números y guiones."
  }
}

variable "environment" {
  description = "Ambiente de despliegue de la infraestructura."
  type        = string
  default     = "dev"
  nullable    = false

  validation {
    condition     = contains(["dev", "qa", "staging", "prod"], var.environment)
    error_message = "environment debe ser dev, qa, staging o prod."
  }
}

variable "vpc_cidr" {
  description = "Bloque CIDR IPv4 de la VPC que contiene las subredes públicas y privadas."
  type        = string
  default     = "10.0.0.0/16"
  nullable    = false

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr)) && can(cidrhost(var.vpc_cidr, 0))
    error_message = "vpc_cidr debe ser un bloque CIDR IPv4 válido, por ejemplo 10.0.0.0/16."
  }
}

variable "public_subnet_cidrs" {
  description = "Bloques CIDR de las subredes públicas; cada bloque se asigna a una zona de disponibilidad disponible."
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
  nullable    = false

  validation {
    condition     = length(var.public_subnet_cidrs) >= 2
    error_message = "Deben configurarse al menos dos subredes públicas para distribuir la red entre zonas de disponibilidad."
  }

  validation {
    condition     = alltrue([for cidr in var.public_subnet_cidrs : can(cidrnetmask(cidr)) && can(cidrhost(cidr, 0))])
    error_message = "Todos los elementos de public_subnet_cidrs deben ser bloques CIDR IPv4 válidos."
  }

  validation {
    condition     = length(var.public_subnet_cidrs) == length(distinct(var.public_subnet_cidrs))
    error_message = "public_subnet_cidrs no puede contener bloques CIDR duplicados."
  }
}

variable "private_subnet_cidrs" {
  description = "Bloques CIDR de las subredes privadas destinadas al cómputo del servicio."
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
  nullable    = false

  validation {
    condition     = length(var.private_subnet_cidrs) >= 2
    error_message = "Deben configurarse al menos dos subredes privadas para distribuir la red entre zonas de disponibilidad."
  }

  validation {
    condition     = alltrue([for cidr in var.private_subnet_cidrs : can(cidrnetmask(cidr)) && can(cidrhost(cidr, 0))])
    error_message = "Todos los elementos de private_subnet_cidrs deben ser bloques CIDR IPv4 válidos."
  }

  validation {
    condition     = length(var.private_subnet_cidrs) == length(distinct(var.private_subnet_cidrs))
    error_message = "private_subnet_cidrs no puede contener bloques CIDR duplicados."
  }
}

variable "availability_zone_count" {
  description = "Cantidad de zonas de disponibilidad que se seleccionan del resultado real del proveedor."
  type        = number
  default     = 2
  nullable    = false

  validation {
    condition     = var.availability_zone_count >= 2 && var.availability_zone_count <= 4 && floor(var.availability_zone_count) == var.availability_zone_count
    error_message = "availability_zone_count debe ser un número entero entre 2 y 4."
  }
}

variable "ami_id" {
  description = "AMI de Amazon Linux 2023 para arquitectura x86_64; debe reemplazarse por una AMI equivalente si se cambia de región."
  type        = string
  default     = "ami-0c101f26f147fa7fd"
  nullable    = false

  validation {
    condition     = can(regex("^ami-[a-z0-9]+$", var.ami_id))
    error_message = "ami_id debe ser un identificador válido de AMI con el formato ami-xxxxxxxxxxxxxxxxx."
  }
}

variable "instance_type" {
  description = "Tipo de instancia EC2 utilizada para ejecutar el cómputo del servicio de notificaciones."
  type        = string
  default     = "t3.micro"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]*\\.[a-z0-9]+$", var.instance_type))
    error_message = "instance_type debe tener un formato válido de tipo de instancia de AWS, por ejemplo t3.micro."
  }
}

variable "egress_rules" {
  description = "Reglas de salida del grupo de seguridad de cómputo; no se definen reglas de ingreso."
  type = list(object({
    description = string
    protocol    = string
    from_port   = number
    to_port     = number
    cidr_blocks = list(string)
  }))
  default = [
    {
      description = "Salida HTTPS para actualizaciones y comunicación cifrada con servicios externos"
      protocol    = "tcp"
      from_port   = 443
      to_port     = 443
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]
  nullable = false

  validation {
    condition = alltrue([
      for rule in var.egress_rules :
      contains(["tcp", "udp"], rule.protocol) &&
      rule.from_port >= 0 &&
      rule.from_port <= 65535 &&
      floor(rule.from_port) == rule.from_port &&
      rule.to_port >= rule.from_port &&
      rule.to_port <= 65535 &&
      floor(rule.to_port) == rule.to_port &&
      length(rule.cidr_blocks) > 0 &&
      alltrue([for cidr in rule.cidr_blocks : can(cidrnetmask(cidr))])
    ])
    error_message = "Cada regla de egreso debe usar protocolo tcp o udp, puertos enteros válidos y al menos un CIDR IPv4 válido."
  }
}

variable "tags" {
  description = "Etiquetas comunes aplicadas a los recursos; se complementan con las etiquetas específicas de cada módulo."
  type        = map(string)
  default = {
    Project     = "notification-service"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
  nullable = false

  validation {
    condition = alltrue([
      for key, value in var.tags :
      length(trimspace(key)) > 0 && length(trimspace(value)) > 0
    ])
    error_message = "Las claves y los valores de tags deben ser cadenas no vacías."
  }
}

// === ARCHIVO: modules/network/public_route_associations/variables.tf ===
# Asocia las subredes públicas con la tabla de rutas pública del módulo de red.
# El módulo recibe un mapa de identificadores para crear una asociación por subred
# sin conocer cuántas zonas de disponibilidad se aprovisionaron.

variable "route_table_id" {
  description = "Identificador de la tabla de rutas pública que se asociará a cada subred pública."
  type        = string
  nullable    = false

  validation {
    condition     = length(trimspace(var.route_table_id)) > 0
    error_message = "La tabla de rutas pública es obligatoria para asociar las subredes públicas."
  }
}

variable "public_subnet_ids" {
  description = "Mapa de subredes públicas, indexado por una clave estable de zona o CIDR, con el identificador de cada subred."
  type        = map(string)
  nullable    = false

  validation {
    condition     = alltrue([for subnet_id in values(var.public_subnet_ids) : length(trimspace(subnet_id)) > 0])
    error_message = "Cada subred pública del mapa debe tener un identificador no vacío."
  }
}

// === ARCHIVO: modules/compute/security_group/variables.tf ===
# Security group del cómputo del servicio de notificaciones.
# El módulo no abre ingreso: la instancia solo necesita egreso HTTPS hacia el CIDR autorizado.

variable "vpc_id" {
  description = "Identificador de la VPC donde se crea el security group del cómputo."
  type        = string
  nullable    = false

  validation {
    condition     = length(trimspace(var.vpc_id)) > 0
    error_message = "La VPC es obligatoria: el security group debe pertenecer a la red del reto."
  }
}

variable "https_egress_cidr" {
  description = "Bloque CIDR autorizado para el egreso HTTPS de la instancia. Ajústalo al rango corporativo cuando el servicio no requiera salida a Internet."
  type        = string
  default     = "0.0.0.0/0"
  nullable    = false

  validation {
    condition     = can(cidrnetmask(var.https_egress_cidr))
    error_message = "El CIDR de egreso HTTPS debe ser un bloque IPv4 válido en notación CIDR, por ejemplo 10.0.0.0/16."
  }
}

variable "tags" {
  description = "Etiquetas comunes que se aplican al security group junto con el nombre específico del recurso."
  type        = map(string)
  default     = {}
  nullable    = false
}

// === ARCHIVO: modules/compute/instance/variables.tf ===
# Contrato del módulo de cómputo: AMI, tipo de instancia y su lista aprobada,
# subred privada, security group y etiquetas. La instancia se crea sin IP pública
# y con IMDSv2 obligatorio; esos controles viven en el recurso, no en las entradas.

variable "ami_id" {
  description = "Identificador de la AMI aprobada para el servicio de notificaciones. La raíz la inyecta por ambiente para evitar imágenes obsoletas."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.ami_id == null || length(trimspace(var.ami_id)) > 0
    error_message = "Si se declara una AMI debe ser un identificador no vacío; usa null para delegar la resolución a la raíz."
  }
}

variable "instance_type" {
  description = "Tipo de instancia solicitado para el cómputo. Debe pertenecer a la lista aprobada por costo y capacidad."
  type        = string
  default     = "t3.micro"
  nullable    = false

  validation {
    condition     = contains(var.allowed_instance_types, var.instance_type)
    error_message = "El tipo de instancia debe estar incluido en allowed_instance_types."
  }
}

variable "allowed_instance_types" {
  description = "Lista de tipos de instancia autorizados para este servicio. Permite endurecer el gobierno sin modificar el módulo."
  type        = list(string)
  default     = ["t2.micro", "t2.small", "t3.micro", "t3.small", "t3.medium"]
  nullable    = false

  validation {
    condition     = length(var.allowed_instance_types) > 0 && alltrue([for instance_type in var.allowed_instance_types : length(trimspace(instance_type)) > 0])
    error_message = "La lista aprobada debe contener al menos un tipo de instancia y ningún elemento vacío."
  }
}

variable "subnet_id" {
  description = "Subred privada donde se ubica la instancia. No se asigna IP pública ni se usan subredes de borde."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.subnet_id == null || length(trimspace(var.subnet_id)) > 0
    error_message = "Si se declara una subred privada debe ser un identificador no vacío."
  }
}

variable "security_group_id" {
  description = "Security group aplicado a la instancia. Debe ser el grupo sin reglas de ingreso creado para el cómputo."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.security_group_id == null || length(trimspace(var.security_group_id)) > 0
    error_message = "Si se declara un security group debe ser un identificador no vacío."
  }
}

variable "tags" {
  description = "Etiquetas comunes del servicio que se combinan con el Name de la instancia y del volumen raíz."
  type        = map(string)
  default     = {}
  nullable    = false
}
```
