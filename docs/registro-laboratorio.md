# Registro do laboratório

Evidências das atividades manuais (servidor, banco, telas e navegador). Preencha cada seção depois de executar a aula.
Anote apenas os **nomes** das variáveis de ambiente e o resultado das verificações: nunca registre senhas ou valores secretos.

Modelo por aula:

- **Data:**
- **Ambiente:** (JDK, Maven, MySQL, Tomcat, navegador)
- **Ações executadas:**
- **Evidências:** (saída do Console, status HTTP, trechos de XML/JSON, capturas)
- **Resultado:** (aprovado / reprovado / pendente)
- **Observações:**

---

## Aula 51 - Publicar o SOAP no Tomcat localhost

Critério da aula: o Tomcat inicia e o WSDL de mesas é acessível com a identidade autorizada
(`http://localhost:8080/restaurante/soap/mesas?wsdl`).

- **Data:**
- **Variáveis configuradas (só os nomes):** DB_URL, DB_USER, DB_PASSWORD, RESTAURANTE_ADMIN_PASSWORD, RESTAURANTE_GARCOM_PASSWORD, PUBLIC_BASE_URL
- **Ações executadas:**
- **Evidências:**
- **Resultado:**
- **Observações:**

## Aula 60 - Testar as duas telas contra o SOAP local

Critério da aula: as duas janelas realizam o fluxo combinado e o pedido fechado recusa novas alterações.

- **Data:**
- **Ações executadas:**
- **Evidências:**
- **Resultado:**
- **Observações:**

## Aula 65 - Gerar e conferir QR em localhost

Critério da aula: o PNG do QR corresponde ao endereço do cardápio da mesa escolhida.

- **Data:**
- **Mesa e endereço conferidos:**
- **Ações executadas:**
- **Evidências:**
- **Resultado:**
- **Observações:**

## Aula 82 - Executar o sistema completo em localhost

Critério da aula: o ciclo de 149,00 passa nas duas versões e o histórico permanece após reiniciar.

- **Data:**
- **Resultado de `mvn clean verify`:**
- **SOAP (`http://localhost:8080/restaurante`):**
- **REST (`http://localhost:8081`):**
- **Cardápios (SOAP e REST):**
- **Histórico após reiniciar:**
- **Evidências:**
- **Resultado:**
- **Observações:**

## Aula 83 - Comparar SOAP e REST construídos

Critério da aula: o registro compara XML/JSON, WSDL/OpenAPI, autenticação e erros com evidências.

| Aspecto | SOAP | REST | Evidência |
|---|---|---|---|
| Formato da mensagem (XML/JSON) | | | |
| Contrato (WSDL/OpenAPI) | | | |
| Autenticação | | | |
| Erros (Fault/status HTTP) | | | |

- **Data:**
- **Conclusões:**

## Aula 84 - Resolver problemas do laboratório

Critério da aula: o registro contém sintoma, evidência, causa, correção e uma nova verificação.

| Sintoma | Evidência | Causa | Correção | Nova verificação |
|---|---|---|---|---|
| | | | | |

- **Data:**
- **Observações:**

## Aula 85 - Conferir a construção e estender o sistema

Critério da aula: o registro aponta o que foi executado, os resultados e o plano de uma extensão.

- **Data:**
- **Evidências reunidas:** preço histórico, mesa ocupada, pedido fechado, concorrência, autorização, persistência no MySQL
- **Relatórios de teste (`target/surefire-reports`):**
- **Extensão escolhida e critérios verificáveis:**
- **Observações:**
