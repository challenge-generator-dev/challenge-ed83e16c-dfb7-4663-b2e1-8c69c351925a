# Aprovisionamiento de infraestructura con Terraform

El objetivo es aprovisionar la red y el computo del servicio de notificaciones utilizando Terraform en AWS. El servicio de notificaciones requiere una red VPC con subredes públicas y privadas, y una instancia EC2 para el computo. La infraestructura debe ser versionada y desplegada de manera idónea.

## Informacion General

| Campo | Valor |
|-------|-------|
| **Tema** | Infraestructura como codigo con Terraform |
| **Nivel** | advanced-l2 |
| **Tipo** | practical |
| **Tiempo estimado** | 8 horas |

## Stack

- **Lenguaje:** HCL
- **Framework:** Terraform
- **Version:** Terraform >= 1.10, < 2.0; AWS Provider ~> 5.0

## Fases del Reto

### Fase 0: Configuración del Proyecto

**Objetivo:** Tener el proyecto base del reto funcionando en tu máquina: clonar el repositorio, instalar las herramientas y verificar que compila y arranca antes de empezar a practicar.

**Tiempo estimado:** 15-30 minutos

**Instrucciones:**

- Instala las herramientas para ejecutar el proyecto: Terraform 1.5+.
- Clona el repositorio del reto (el enlace viene en la entrega del reto y en la sección "Repositorio del Proyecto" del PDF) y ábrelo en tu IDE.
- Instala las dependencias y compila ejecutando `terraform init -backend=false && terraform -chdir=modules/compute/instance init -backend=false && terraform -chdir=modules/compute/security_group init -backend=false && terraform -chdir=modules/network/availability_zones init -backend=false && terraform -chdir=modules/network/internet_gateway init -backend=false && terraform -chdir=modules/network/private_subnets init -backend=false && terraform -chdir=modules/network/public_route_associations init -backend=false && terraform -chdir=modules/network/public_route_table init -backend=false && terraform -chdir=modules/network/public_subnets init -backend=false && terraform -chdir=modules/network/vpc init -backend=false && terraform validate && terraform -chdir=modules/compute/instance validate && terraform -chdir=modules/compute/security_group validate && terraform -chdir=modules/network/availability_zones validate && terraform -chdir=modules/network/internet_gateway validate && terraform -chdir=modules/network/private_subnets validate && terraform -chdir=modules/network/public_route_associations validate && terraform -chdir=modules/network/public_route_table validate && terraform -chdir=modules/network/public_subnets validate && terraform -chdir=modules/network/vpc validate` en la raíz del repositorio.
- Confirma que el comando termina sin errores: el proyecto arranca y sus pruebas corren.
- Ubica los archivos de práctica: son los que contienen `TODO(reto)` (búscalos en el repositorio). Lee el README.md y el AGENTS.md antes de empezar.

**Entregable:** El proyecto compila/arranca sin errores con `terraform init -backend=false && terraform -chdir=modules/compute/instance init -backend=false && terraform -chdir=modules/compute/security_group init -backend=false && terraform -chdir=modules/network/availability_zones init -backend=false && terraform -chdir=modules/network/internet_gateway init -backend=false && terraform -chdir=modules/network/private_subnets init -backend=false && terraform -chdir=modules/network/public_route_associations init -backend=false && terraform -chdir=modules/network/public_route_table init -backend=false && terraform -chdir=modules/network/public_subnets init -backend=false && terraform -chdir=modules/network/vpc init -backend=false && terraform validate && terraform -chdir=modules/compute/instance validate && terraform -chdir=modules/compute/security_group validate && terraform -chdir=modules/network/availability_zones validate && terraform -chdir=modules/network/internet_gateway validate && terraform -chdir=modules/network/private_subnets validate && terraform -chdir=modules/network/public_route_associations validate && terraform -chdir=modules/network/public_route_table validate && terraform -chdir=modules/network/public_subnets validate && terraform -chdir=modules/network/vpc validate`.

<details>
<summary>Pistas de conocimiento</summary>

- Los archivos con `TODO(reto)` son el ejercicio: el resto del repositorio ya está resuelto y no hace falta tocarlo.
- Si el comando de verificación falla, revisa la versión de las herramientas instaladas antes de modificar código.
- AGENTS.md describe el reto, el comando de verificación y las reglas del repositorio.

</details>

### Fase 1: Configuración inicial de Terraform

**Objetivo:** Configurar el entorno de Terraform para trabajar con AWS.

**Tiempo estimado:** 2 horas

**Instrucciones:**

- Configurar el archivo de configuración de Terraform para autenticarse con AWS.
- Definir las variables necesarias para el aprovisionamiento de la infraestructura.

**Entregable:** Archivo de configuración de Terraform con las variables y proveedores definidos.

<details>
<summary>Pistas de conocimiento</summary>

- Uso de variables en Terraform
- Autenticación con proveedores en Terraform

</details>

### Fase 2: Aprovisionamiento de la red VPC

**Objetivo:** Crear una red VPC con subredes públicas y privadas en AWS utilizando Terraform.

**Tiempo estimado:** 3 horas

**Instrucciones:**

- Reanclea el aprovisionamiento a las piezas p2-p7; cada bloque resource o data debe conservar su propio archivo dentro del módulo.
- Sustituye el apply contra AWS por pruebas de plan con mock_provider; la práctica no requiere credenciales ni crea infraestructura real.
- La aceptación debe comprobar la distribución por zonas, el enrutamiento público explícito, la ausencia de exposición de las subredes privadas y los fallos por CIDR o capacidad insuficiente.

**Entregable:** Módulo de red versionado que declara la VPC, las subredes, el gateway de Internet, la ruta pública y sus asociaciones, verificado mediante planes con proveedor simulado.

<details>
<summary>Pistas de conocimiento</summary>

- Creación de recursos en Terraform
- Configuración de redes VPC en AWS

</details>

### Fase 3: Aprovisionamiento de la instancia EC2

**Objetivo:** Crear una instancia EC2 para el computo del servicio de notificaciones en AWS utilizando Terraform.

**Tiempo estimado:** 3 horas

**Instrucciones:**

- Reanclea el aprovisionamiento a las piezas p8-p9 y conserva cada recurso en su propio archivo.
- La aceptación se ejecuta con proveedor AWS simulado; no se invoca apply ni se depende de una AMI o una cuenta AWS real.
- Comprueba tanto el plan válido como los rechazos por tipo de instancia no aprobado, AMI ausente, egreso inválido o subred privada no disponible.

**Entregable:** Módulo de cómputo versionado con security group e instancia EC2 privada, endurecida y verificable mediante pruebas de plan.

<details>
<summary>Pistas de conocimiento</summary>

- Creación de recursos en Terraform
- Configuración de instancias EC2 en AWS

</details>

## Dimensiones Evaluadas

- **queEs**: ¿Qué es Terraform y para qué se utiliza en el aprovisionamiento de infraestructura?
- **paraQueSirve**: ¿Para qué sirve versionar la infraestructura con Terraform?
- **comoSeUsa**: ¿Cómo se utiliza Terraform para crear una red VPC y una instancia EC2 en AWS?
- **erroresComunes**: ¿Cuáles son los errores comunes al aprovisionar infraestructura con Terraform?
- **queDecisionesImplica**: ¿Qué decisiones implica el aprovisionamiento de infraestructura con Terraform en AWS?

## Criterios de Evaluacion

- Configuración inicial de Terraform con variables y proveedores definidos.
- Creación de una red VPC con subredes públicas y privadas en AWS utilizando Terraform.
- Creación de una instancia EC2 para el computo del servicio de notificaciones en AWS utilizando Terraform.

## Mapa de fases

La **Fase 0** es clonar el repositorio, instalar dependencias y correr las pruebas de aceptacion: todas fallan porque la logica de cada pieza esta pendiente.

| Fase | Pieza (skill) | Archivo:simbolo | Criterios | Prueba | Comando |
|------|---------------|-----------------|-----------|--------|---------|
| f1 — Configuración inicial de Terraform | descubrimiento y filtrado de datos del proveedor | `modules/network/availability_zones/availability_zones.tf:data.aws_availability_zones.available` | La configuración declara required_version, el proveedor AWS con versión acotada y variables para región y entorno, sin credenciales estáticas.; El data source de zonas de disponibilidad solo expone zonas en estado available y no inventa zonas cuando la región devuelve menos de las esperadas.; Una región inválida o un fallo de la API de AWS produce un diagnóstico y detiene el plan; no se interpreta como una lista vacía exitosa.; La configuración supera fmt y validate, y los casos de aceptación de p1 se ejecutan con el proveedor AWS simulado, sin credenciales ni apply. | `tests/acceptance/f1.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f1.tftest.hcl` |
| f2 — Aprovisionamiento de la red VPC | modelado de red y validación de CIDR | `modules/network/vpc/vpc.tf:aws_vpc.this` | Se planifica una VPC con CIDR configurable, DNS habilitado y subredes públicas y privadas distribuidas en al menos dos zonas de disponibilidad cuando la región las ofrece.; Cada subred pública tiene asignación automática de IP pública y una asociación explícita a una tabla con ruta 0.0.0.0/0 hacia el gateway de Internet.; Las subredes privadas no reciben IP pública ni asociación a la tabla pública y conservan únicamente el enrutamiento local de la VPC.; Un CIDR inválido o solapado, una correspondencia AZ/CIDR incompleta o una cantidad insuficiente de zonas detiene el plan antes de producir una red parcial.; La suite de p2-p7 usa proveedor AWS simulado y no ejecuta apply. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Aprovisionamiento de la red VPC | subneteo público y distribución por zona | `modules/network/public_subnets/public_subnets.tf:aws_subnet.public` | Se planifica una VPC con CIDR configurable, DNS habilitado y subredes públicas y privadas distribuidas en al menos dos zonas de disponibilidad cuando la región las ofrece.; Cada subred pública tiene asignación automática de IP pública y una asociación explícita a una tabla con ruta 0.0.0.0/0 hacia el gateway de Internet.; Las subredes privadas no reciben IP pública ni asociación a la tabla pública y conservan únicamente el enrutamiento local de la VPC.; Un CIDR inválido o solapado, una correspondencia AZ/CIDR incompleta o una cantidad insuficiente de zonas detiene el plan antes de producir una red parcial.; La suite de p2-p7 usa proveedor AWS simulado y no ejecuta apply. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Aprovisionamiento de la red VPC | segmentación privada y validación de capacidad | `modules/network/private_subnets/private_subnets.tf:aws_subnet.private` | Se planifica una VPC con CIDR configurable, DNS habilitado y subredes públicas y privadas distribuidas en al menos dos zonas de disponibilidad cuando la región las ofrece.; Cada subred pública tiene asignación automática de IP pública y una asociación explícita a una tabla con ruta 0.0.0.0/0 hacia el gateway de Internet.; Las subredes privadas no reciben IP pública ni asociación a la tabla pública y conservan únicamente el enrutamiento local de la VPC.; Un CIDR inválido o solapado, una correspondencia AZ/CIDR incompleta o una cantidad insuficiente de zonas detiene el plan antes de producir una red parcial.; La suite de p2-p7 usa proveedor AWS simulado y no ejecuta apply. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Aprovisionamiento de la red VPC | conectividad de borde de la VPC | `modules/network/internet_gateway/internet_gateway.tf:aws_internet_gateway.this` | Se planifica una VPC con CIDR configurable, DNS habilitado y subredes públicas y privadas distribuidas en al menos dos zonas de disponibilidad cuando la región las ofrece.; Cada subred pública tiene asignación automática de IP pública y una asociación explícita a una tabla con ruta 0.0.0.0/0 hacia el gateway de Internet.; Las subredes privadas no reciben IP pública ni asociación a la tabla pública y conservan únicamente el enrutamiento local de la VPC.; Un CIDR inválido o solapado, una correspondencia AZ/CIDR incompleta o una cantidad insuficiente de zonas detiene el plan antes de producir una red parcial.; La suite de p2-p7 usa proveedor AWS simulado y no ejecuta apply. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Aprovisionamiento de la red VPC | enrutamiento público explícito | `modules/network/public_route_table/route_table.tf:aws_route_table.public` | Se planifica una VPC con CIDR configurable, DNS habilitado y subredes públicas y privadas distribuidas en al menos dos zonas de disponibilidad cuando la región las ofrece.; Cada subred pública tiene asignación automática de IP pública y una asociación explícita a una tabla con ruta 0.0.0.0/0 hacia el gateway de Internet.; Las subredes privadas no reciben IP pública ni asociación a la tabla pública y conservan únicamente el enrutamiento local de la VPC.; Un CIDR inválido o solapado, una correspondencia AZ/CIDR incompleta o una cantidad insuficiente de zonas detiene el plan antes de producir una red parcial.; La suite de p2-p7 usa proveedor AWS simulado y no ejecuta apply. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Aprovisionamiento de la red VPC | asociación de rutas por subred | — | Se planifica una VPC con CIDR configurable, DNS habilitado y subredes públicas y privadas distribuidas en al menos dos zonas de disponibilidad cuando la región las ofrece.; Cada subred pública tiene asignación automática de IP pública y una asociación explícita a una tabla con ruta 0.0.0.0/0 hacia el gateway de Internet.; Las subredes privadas no reciben IP pública ni asociación a la tabla pública y conservan únicamente el enrutamiento local de la VPC.; Un CIDR inválido o solapado, una correspondencia AZ/CIDR incompleta o una cantidad insuficiente de zonas detiene el plan antes de producir una red parcial.; La suite de p2-p7 usa proveedor AWS simulado y no ejecuta apply. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f3 — Aprovisionamiento de la instancia EC2 | mínimo privilegio de red para cómputo | — | El plan contiene exactamente una instancia EC2 asociada a la subred privada inyectada, sin dirección IP pública y con el security group de la práctica.; La instancia exige IMDSv2, cifra su volumen raíz y recibe las etiquetas del servicio de notificaciones.; El security group no declara reglas de entrada y limita la salida al puerto TCP 443 hacia el CIDR autorizado.; Un tipo de instancia no aprobado, una AMI vacía o una subred privada ausente detiene el plan y nunca provoca una alternativa pública.; La suite de p8-p9 usa proveedor AWS simulado y no ejecuta apply. | — | — |
| f3 — Aprovisionamiento de la instancia EC2 | cómputo privado y hardening de EC2 | — | El plan contiene exactamente una instancia EC2 asociada a la subred privada inyectada, sin dirección IP pública y con el security group de la práctica.; La instancia exige IMDSv2, cifra su volumen raíz y recibe las etiquetas del servicio de notificaciones.; El security group no declara reglas de entrada y limita la salida al puerto TCP 443 hacia el CIDR autorizado.; Un tipo de instancia no aprobado, una AMI vacía o una subred privada ausente detiene el plan y nunca provoca una alternativa pública.; La suite de p8-p9 usa proveedor AWS simulado y no ejecuta apply. | — | — |

## Pruebas de aceptacion

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

## Verificacion

El proyecto esta listo para trabajar cuando este comando corre sin errores:

```bash
terraform init -backend=false && terraform -chdir=modules/compute/instance init -backend=false && terraform -chdir=modules/compute/security_group init -backend=false && terraform -chdir=modules/network/availability_zones init -backend=false && terraform -chdir=modules/network/internet_gateway init -backend=false && terraform -chdir=modules/network/private_subnets init -backend=false && terraform -chdir=modules/network/public_route_associations init -backend=false && terraform -chdir=modules/network/public_route_table init -backend=false && terraform -chdir=modules/network/public_subnets init -backend=false && terraform -chdir=modules/network/vpc init -backend=false && terraform validate && terraform -chdir=modules/compute/instance validate && terraform -chdir=modules/compute/security_group validate && terraform -chdir=modules/network/availability_zones validate && terraform -chdir=modules/network/internet_gateway validate && terraform -chdir=modules/network/private_subnets validate && terraform -chdir=modules/network/public_route_associations validate && terraform -chdir=modules/network/public_route_table validate && terraform -chdir=modules/network/public_subnets validate && terraform -chdir=modules/network/vpc validate
```

---

*Reto generado automaticamente por Challenge Generator - Pragma*
