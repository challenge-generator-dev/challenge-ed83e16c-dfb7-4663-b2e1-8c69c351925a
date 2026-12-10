# AGENTS.md

Instrucciones para el agente de IA que abra este repositorio (Claude Code, Cursor, Codex, Copilot, Gemini). Se cargan solas: no hay que pegar nada en ningun chat.

## Que es este repositorio

Es el codigo base de un reto de aprendizaje de Pragma: **Aprovisionamiento de infraestructura con Terraform**.

| | |
|---|---|
| Tema | Infraestructura como codigo con Terraform |
| Nivel | advanced-l2 |
| Chapter | DevSecOps |
| Especialidad | DevSecOps |
| Stack | HCL / Terraform |
| Patron arquitectonico | Composición raíz de módulos Terraform de responsabilidad única para red y cómputo, con contratos de variables y salidas, validación de planes y configuración separada por ambiente. |
| Tiempo estimado | 8 horas |

## Receta del stack

Esqueleto obligatorio:

- `azure-pipelines.yml o .github/workflows/*.yml con stages reales`
- `Dockerfile multi-stage`
- `.dockerignore`
- `main.tf, variables.tf y outputs.tf de Terraform en la raiz del proyecto`
- `environments/{env}/terraform.tfvars`
- `scripts/ con los scripts de build y healthcheck`
- `sonar-project.properties`

Trampas conocidas:

- `required_version` de Terraform va como RANGO (`>= 1.5`), nunca exacto: pineado, el proyecto no corre con otra version instalada.
- Los providers tambien con restriccion flexible (`~> 5.0`).
- El Dockerfile multi-stage necesita que la etapa final copie el artefacto de la etapa de build, no el codigo fuente.

## Tu tarea

Dejar este proyecto en estado **verificable**: que el comando de verificacion corra sin errores. Escribi los archivos en disco, en este repositorio. No generes ZIPs ni archivos adjuntos.

En orden:

1. Corre `terraform init -backend=false && terraform -chdir=modules/compute/instance init -backend=false && terraform -chdir=modules/compute/security_group init -backend=false && terraform -chdir=modules/network/availability_zones init -backend=false && terraform -chdir=modules/network/internet_gateway init -backend=false && terraform -chdir=modules/network/private_subnets init -backend=false && terraform -chdir=modules/network/public_route_associations init -backend=false && terraform -chdir=modules/network/public_route_table init -backend=false && terraform -chdir=modules/network/public_subnets init -backend=false && terraform -chdir=modules/network/vpc init -backend=false && terraform validate && terraform -chdir=modules/compute/instance validate && terraform -chdir=modules/compute/security_group validate && terraform -chdir=modules/network/availability_zones validate && terraform -chdir=modules/network/internet_gateway validate && terraform -chdir=modules/network/private_subnets validate && terraform -chdir=modules/network/public_route_associations validate && terraform -chdir=modules/network/public_route_table validate && terraform -chdir=modules/network/public_subnets validate && terraform -chdir=modules/network/vpc validate` y mira que falla.
2. Completa lo que falte de la lista de abajo: manifiesto de dependencias, punto de entrada, capa de interfaz y las capas del patron declarado.
3. Arregla SOLO los errores que impiden compilar o arrancar.
4. Volve a correr `terraform init -backend=false && terraform -chdir=modules/compute/instance init -backend=false && terraform -chdir=modules/compute/security_group init -backend=false && terraform -chdir=modules/network/availability_zones init -backend=false && terraform -chdir=modules/network/internet_gateway init -backend=false && terraform -chdir=modules/network/private_subnets init -backend=false && terraform -chdir=modules/network/public_route_associations init -backend=false && terraform -chdir=modules/network/public_route_table init -backend=false && terraform -chdir=modules/network/public_subnets init -backend=false && terraform -chdir=modules/network/vpc init -backend=false && terraform validate && terraform -chdir=modules/compute/instance validate && terraform -chdir=modules/compute/security_group validate && terraform -chdir=modules/network/availability_zones validate && terraform -chdir=modules/network/internet_gateway validate && terraform -chdir=modules/network/private_subnets validate && terraform -chdir=modules/network/public_route_associations validate && terraform -chdir=modules/network/public_route_table validate && terraform -chdir=modules/network/public_subnets validate && terraform -chdir=modules/network/vpc validate` hasta que pase.
5. Pará ahí.

## Regla dura: las fases son trabajo del humano

**PROHIBIDO implementar los entregables de las fases.** El valor del reto esta en que la persona los resuelva. Tu trabajo es que tenga un proyecto que arranca; el hueco pedagogico se queda como esta.

No resuelvas nada de esto:

- **Fase 1 — Configuración inicial de Terraform**: Archivo de configuración de Terraform con las variables y proveedores definidos.
- **Fase 2 — Aprovisionamiento de la red VPC**: Módulo de red versionado que declara la VPC, las subredes, el gateway de Internet, la ruta pública y sus asociaciones, verificado mediante planes con proveedor simulado.
- **Fase 3 — Aprovisionamiento de la instancia EC2**: Módulo de cómputo versionado con security group e instancia EC2 privada, endurecida y verificable mediante pruebas de plan.

Distincion operativa:

- **Arreglar** (si): import faltante, tipo que no existe, dependencia sin declarar, error de sintaxis, archivo referenciado que no existe.
- **No tocar** (no): logica de negocio incompleta, validaciones ausentes, secretos hardcodeados, APIs deprecadas que funcionan, concurrencia insegura, patrones mejorables. Eso es lo que la persona tiene que encontrar.

## Superficie de practica (NO completes)

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs. No toques la logica que el reto pide completar.

- [ ] `modules/network/availability_zones/availability_zones.tf` — La pieza p1 (descubrimiento y filtrado de datos del proveedor, fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/network/vpc/vpc.tf` — La pieza p2 (modelado de red y validación de CIDR, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/network/public_subnets/public_subnets.tf` — La pieza p3 (subneteo público y distribución por zona, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/network/private_subnets/private_subnets.tf` — La pieza p4 (segmentación privada y validación de capacidad, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/network/internet_gateway/internet_gateway.tf` — La pieza p5 (conectividad de borde de la VPC, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/network/public_route_table/route_table.tf` — La pieza p6 (enrutamiento público explícito, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).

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

## Pruebas de aceptacion y ubicacion de la logica

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

La logica de cada pieza va en su archivo; no la muevas a otro.

## Lo que falta y tenes que completar

Referencias no verificadas para: .hcl. El analisis estatico no cubre esos lenguajes: que no se haya listado nada NO garantiza que no haya referencias colgando. Corre el comando de verificacion para encontrarlas.

### Presentes (21)

- `main.tf`
- `versions.tf`
- `providers.tf`
- `modules/network/availability_zones/variables.tf`
- `modules/network/vpc/variables.tf`
- `modules/network/public_subnets/variables.tf`
- `modules/network/private_subnets/variables.tf`
- `modules/network/internet_gateway/variables.tf`
- `modules/network/public_route_table/variables.tf`
- `modules/network/availability_zones/availability_zones.tf`
- `modules/network/vpc/vpc.tf`
- `modules/network/public_subnets/public_subnets.tf`
- `modules/network/private_subnets/private_subnets.tf`
- `modules/network/internet_gateway/internet_gateway.tf`
- `modules/network/public_route_table/route_table.tf`
- `tests/acceptance/f1.tftest.hcl`
- `tests/acceptance/f2.tftest.hcl`
- `variables.tf`
- `modules/network/public_route_associations/variables.tf`
- `modules/compute/security_group/variables.tf`
- `modules/compute/instance/variables.tf`

### Capas del patron declarado

Son las capas que la propuesta arquitectonica plantea, marcadas segun existan hoy en el repo. Orientan donde poner el codigo nuevo; no son una condicion para compilar.

- `.` (ausente)
- `environments/dev` (ausente)
- `modules/network/availability_zones` (presente)
- `modules/network/vpc` (presente)
- `modules/network/public_subnets` (presente)
- `modules/network/private_subnets` (presente)
- `modules/network/internet_gateway` (presente)
- `modules/network/public_route_table` (presente)
- `modules/network/public_route_associations` (presente)
- `modules/compute/security_group` (presente)
- `modules/compute/instance` (presente)

## Verificacion

```bash
terraform init -backend=false && terraform -chdir=modules/compute/instance init -backend=false && terraform -chdir=modules/compute/security_group init -backend=false && terraform -chdir=modules/network/availability_zones init -backend=false && terraform -chdir=modules/network/internet_gateway init -backend=false && terraform -chdir=modules/network/private_subnets init -backend=false && terraform -chdir=modules/network/public_route_associations init -backend=false && terraform -chdir=modules/network/public_route_table init -backend=false && terraform -chdir=modules/network/public_subnets init -backend=false && terraform -chdir=modules/network/vpc init -backend=false && terraform validate && terraform -chdir=modules/compute/instance validate && terraform -chdir=modules/compute/security_group validate && terraform -chdir=modules/network/availability_zones validate && terraform -chdir=modules/network/internet_gateway validate && terraform -chdir=modules/network/private_subnets validate && terraform -chdir=modules/network/public_route_associations validate && terraform -chdir=modules/network/public_route_table validate && terraform -chdir=modules/network/public_subnets validate && terraform -chdir=modules/network/vpc validate
```

El comando tiene que pasar SIN implementar los archivos de la superficie de practica: solo andamiaje.

Ese comando pasando es la definicion de "terminado" para vos.

## Convenciones que tenes que respetar

- Un solo ecosistema: no declares librerias de otro lenguaje ni mezcles gestores de paquetes.
- Toda libreria que uses tiene que estar declarada en el manifiesto de dependencias.
- Todo import declarado tiene que usarse; todo tipo usado tiene que existir o venir de una dependencia declarada.
- El patron es **Composición raíz de módulos Terraform de responsabilidad única para red y cómputo, con contratos de variables y salidas, validación de planes y configuración separada por ambiente.**: los contratos (interfaces, puertos) los define la capa interna y los implementa la externa, nunca al revés.
- Los archivos que crees llevan implementacion real, no stubs: sin `TODO`, sin cuerpos vacios, sin `// getters y setters`.

## Contexto del candidato

Sirve para calibrar el nivel del codigo, no para resolver las fases.

- Perfil: Chapter DevOps, Especialidad Ingenieria, Tecnología Terraform, Advanced L2
- Brecha que el reto ataca: Aprovisionar infraestructura con Terraform
- Mision: Versionar la infraestructura del servicio de notificaciones

---

*Generado por Challenge Generator — Pragma. `README.md` tiene el enunciado completo del reto para la persona. `PROMPT_MEJORA.md` es la variante para pegar en un chat, si se prefiere ese flujo.*
