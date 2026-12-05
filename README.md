
# Classroom Scheduler

Aplicação para gerar, consultar, validar e comparar horários letivos. Permite gerir versões dos horários e avaliar restrições obrigatórias e preferências dos professores.

## Funcionalidades

- Consultar horários pessoais e horários ativos por curso, ano e semestre.
- Editar dados, unidades curriculares, disponibilidades e preferências dos professores.
- Gerar horários com o algoritmo de otimização multiobjetivo NSGA-II.
- Validar e editar horários, considerando, entre outros aspetos, conflitos, disponibilidade dos professores e adequação das salas.
- Guardar versões, comparar as respetivas penalizações e ativar uma versão anterior.


## Tecnologias

- Java 17 e Spring Boot
- Spring Data JPA e base de dados H2
- jMetal para otimização
- HTML, JavaScript, jQuery e Bootstrap
- Maven Wrapper para compilação e execução

## Requisitos

- JDK 17, com `JAVA_HOME` configurado.
- Acesso à Internet para descarregar o Maven e as dependências na primeira execução. A interface também utiliza bibliotecas disponibilizadas por CDN.

## Executar a aplicação

Na pasta `classroom-scheduler`, execute:

**Windows:**

```bat
mvnw.cmd spring-boot:run
```

**Linux/macOS:**

```sh
./mvnw spring-boot:run
```

Aceda à aplicação em `http://localhost:8080/`.

## GitHub Codespaces

Depois de disponibilizar o repositório no GitHub, abra **Code → Codespaces → Create codespace on NOVAVERSAO** ou selecione o ramo pretendido. O ambiente inclui Java 17 e reencaminha a porta 8080. No terminal do Codespace, execute:

```sh
cd classroom-scheduler
bash mvnw spring-boot:run
```

Abra a aplicação através da URL da porta 8080 no separador **Ports**. Para executar os testes, use `bash mvnw test` na mesma pasta. Os dados em memória perdem-se quando a aplicação termina.
obs: para utilizar o Codespaces é preciso fazer o login no git

## Utilização

1. Selecione um utilizador para consultar o horário pessoal e, quando aplicável, editar os seus dados e preferências.
2. Selecione o curso, o ano e o semestre para gerar ou consultar um horário.
3. Valide o horário gerado, examine as restrições e preferências apresentadas e efetue as alterações necessárias.
4. Guarde o horário e utilize a comparação para analisar duas versões e, se necessário, ativar uma delas.

## Base de dados

Por defeito, a aplicação usa uma base de dados H2 em memória. O esquema é recriado e os dados de demonstração em `classroom-scheduler/src/main/resources/data.sql` são carregados no arranque. **Os dados e as versões guardadas perdem-se quando a aplicação termina.**

A consola H2 está disponível em `http://localhost:8080/h2-console`, com os seguintes dados:

| Campo | Valor |
| --- | --- |
| JDBC URL | `jdbc:h2:mem:horariosdb` |
| Utilizador | `sa` |
| Palavra-passe | Vazia |

A configuração encontra-se em `classroom-scheduler/src/main/resources/application.properties`.

## Compilação e testes

Execute os comandos seguintes na pasta `classroom-scheduler`:

| Operação | Windows | Linux/macOS |
| --- | --- | --- |
| Executar testes | `mvnw.cmd test` | `./mvnw test` |
| Compilar e empacotar | `mvnw.cmd clean package` | `./mvnw clean package` |

Após a compilação, o ficheiro JAR pode ser executado com:

```sh
java -jar target/classroom-scheduler-0.0.1-SNAPSHOT.jar
```

## Estrutura do projeto

```text
classroom-scheduler/
├── pom.xml
├── src/main/java/       Código Java: controladores, serviços, repositórios e otimização
├── src/main/resources/  Configuração, dados iniciais e interface web
└── src/test/java/       Testes automatizados
```
