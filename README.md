# Laboratório Restaurante SOA (SOAP + REST/OpenAPI)

Sistema de restaurante (mesas, categorias, produtos e pedidos) construído com o tutorial
**[Projeto SOAP|OpenAPI – Restaurante do zero](https://sandro-sa.github.io/projeto-aula-soa/)** (85 aulas).
O mesmo núcleo de regras (domínio + aplicação + infraestrutura JDBC) é exposto de duas formas independentes:

| Versão | Tecnologia | Endereço local | Banco MySQL |
|---|---|---|---|
| SOAP | Jakarta XML Web Services (Metro 4.0.5), WAR no Tomcat 10.1 | `http://localhost:8080/restaurante` | `restaurante_soap` |
| REST + OpenAPI | Spring Boot 4.1.2 + springdoc 3.1.0, servidor embutido | `http://localhost:8081` | `restaurante_rest` |

Clientes: desktop Swing (administração e garçom, via SOAP) e cardápio web (HTML/CSS/JS) com QR Code (ZXing).

## Estrutura

```
laboratorio-restaurante-soa/
├── pom.xml                      agregador br.edu.soa:laboratorio-restaurante:2.0.0
├── banco/                       script de criação dos bancos e do usuário MySQL
├── cardapio-web/                cardápio público (index.html, style.css, app.js)
├── diagramas/  docs/            arquitetura, entidades, camadas e registro do laboratório
├── scripts/                     maven.ps1, configurar-sessao.ps1
├── testes/                      rest.http e mensagens SOAP de exemplo
└── source/
    ├── restaurante-soap/        pai br.edu.soa:restaurante-soap:2.0.0
    │   ├── dominio/             records e enums (Mesa, Categoria, Produto, ItemPedido, Pedido)
    │   ├── aplicacao/           casos de uso (Restaurante), porta Repositorio, Falha
    │   ├── infraestrutura/      JDBC, Flyway, credenciais, QR Code
    │   ├── contrato/            XSD + 4 WSDLs (classes Java geradas por wsimport)
    │   ├── servidor/            WAR "restaurante": endpoints SOAP, filtro de autenticação, BFF do cardápio
    │   └── desktop/             cliente Swing
    └── restaurante-rest-openapi/  Spring Boot (parent 4.1.2), depende de br.edu.soa:infraestrutura
```

## Tecnologias e versões

Java 17 (`maven.compiler.release=17`) · Maven 3.9+ (o projeto REST traz o Maven Wrapper) · MySQL 8.4 · Flyway ·
Tomcat 10.1 · Metro 4.0.5 · Spring Boot 4.1.2 · springdoc-openapi 3.1.0 · H2 (somente testes) · ZXing.
O pai SOAP importa o BOM `spring-boot-dependencies` 3.5.16 apenas para gerenciar versões.

## Build

```powershell
mvn clean verify
```

Compila todos os módulos e executa os testes automatizados (H2, Tomcat temporário para o SOAP e MockMvc para o REST).
O WAR fica em `source/restaurante-soap/servidor/target/restaurante.war` e o contrato OpenAPI gerado em
`source/restaurante-rest-openapi/target/openapi.json`. O projeto pode ser importado no Eclipse em
**File → Import → Maven → Existing Maven Projects** (pasta raiz).

## Endereços locais

- WSDL SOAP: `http://localhost:8080/restaurante/soap/mesas?wsdl`
- Swagger UI REST: `http://localhost:8081/swagger-ui/index.html`
- Cardápio SOAP: `http://localhost:8080/restaurante/cardapio/index.html`
- Cardápio REST: `http://localhost:8081/cardapio/index.html`

## Variáveis de ambiente

Nenhuma senha fica em arquivo. Configure no ambiente (ou use `scripts/configurar-sessao.ps1`):

| Variável | Uso |
|---|---|
| `DB_URL` | URL JDBC do banco da versão (`restaurante_soap` ou `restaurante_rest`) |
| `DB_USER` | usuário do banco |
| `DB_PASSWORD` | senha do usuário do banco |
| `RESTAURANTE_ADMIN_PASSWORD` | senha do perfil `admin` (mínimo 12 caracteres) |
| `RESTAURANTE_GARCOM_PASSWORD` | senha do perfil `garcom` (mínimo 12 caracteres, diferente da do admin) |
| `PUBLIC_BASE_URL` | endereço público usado nos QR Codes do cardápio |
| `PORT` | porta do REST (padrão 8081) |
| `SOAP_BASE_URL` | opcional: endereço do SOAP usado pelo cliente desktop |
| `MYSQL_TEST_URL`, `MYSQL_TEST_USER`, `MYSQL_TEST_PASSWORD` | opcionais: habilitam `MySqlLocalTest` contra um MySQL real |

O banco e o usuário são criados com `banco/criar-bancos-mysql.sql` (substitua o placeholder `SUA_SENHA_SEGURA`).

## Créditos

Código e roteiro do tutorial **Projeto SOAP|OpenAPI – Restaurante do zero**:
<https://sandro-sa.github.io/projeto-aula-soa/> (fonte: <https://github.com/sandro-sa/projeto-aula-soa>).
