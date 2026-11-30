# Nexo Mentorias — configurar e executar

Projeto ASP.NET Web Forms em C#, com .NET Framework 4.7.2 e SQL Server. Este guia explica como criar o banco, executar a carga inicial (seeders), criar contas e iniciar o site.

## 1. Estrutura das pastas

Se você recebeu a solução junto com o site, mantenha esta estrutura:

```text
pasta-recebida/
├── PII-PW/
│   └── PII-PW.sln
└── PII-PW1/
    ├── README.md
    ├── Web.config
    ├── App_Data/schema.sql
    ├── docker/sql/areas.sql
    └── ...
```

O `.sln` aponta para `..\PII-PW1\`. Se você recebeu somente `PII-PW1`, abra essa pasta como **Site da Web / Web Site** no Visual Studio e salve uma nova solução. O projeto é do tipo Web Site e não possui `.csproj`.

Escolha um dos caminhos abaixo: **Windows com Visual Studio e LocalDB** ou **Ubuntu com Docker**. São bancos separados; cada caminho tem sua própria configuração.

## 2. O que os seeders fazem

Não há migrations ou comando de seeding do Entity Framework. A preparação usa estes scripts SQL, nesta ordem:

| Ordem | Arquivo | O que faz |
| --- | --- | --- |
| 1 | [`App_Data/schema.sql`](App_Data/schema.sql) | Cria as cinco tabelas e suas restrições. Insere os perfis `aluno`, `professor` e `mentor`. |
| 2 | [`docker/sql/areas.sql`](docker/sql/areas.sql) | Insere as áreas Programação, Banco de dados, Desenvolvimento web e Ferramentas e versionamento. Pode ser executado no Windows também. |

Os scripts verificam a existência das tabelas e dos registros iniciais antes de criá-los. Podem ser executados novamente em um banco com esquema compatível, sem duplicar esses registros. **Eles não migram tabelas antigas nem corrigem um esquema incompatível.** Para a primeira configuração, use um banco novo.

Nenhum desses scripts cria usuários, senhas, mentorias ou inscrições de demonstração. As contas serão criadas pelo site, conforme a seção 5.

## 3. Windows — Visual Studio e SQL Server LocalDB

### 3.1. Pré-requisitos

- Visual Studio com a carga de trabalho **Desenvolvimento para ASP.NET e Web**, incluindo IIS Express.
- Developer Pack/Targeting Pack do **.NET Framework 4.7.2**, usado pelo projeto. Veja a [orientação da Microsoft sobre Developer Packs](https://learn.microsoft.com/en-us/dotnet/framework/install/guide-for-developers).
- SQL Server Express LocalDB. Ele pode ser instalado pelos componentes do Visual Studio Installer, conforme a [documentação do LocalDB](https://learn.microsoft.com/en-us/sql/database-engine/configure-windows/sql-server-express-localdb).
- SQL Server Management Studio (SSMS) para executar os scripts pela interface, ou `sqlcmd` para usar o terminal.

### 3.2. Criar o banco e executar os seeders pelo SSMS

1. Abra o SSMS e conecte-se usando:
   - Tipo: **Mecanismo de Banco de Dados**.
   - Servidor: `(localdb)\MSSQLLocalDB`.
   - Autenticação: **Autenticação do Windows**.
2. Abra uma nova consulta e execute:

   ```sql
   USE master;
   GO
   IF DB_ID(N'NexoMentorias') IS NULL
       CREATE DATABASE NexoMentorias;
   GO
   ```

3. Abra o arquivo `PII-PW1/App_Data/schema.sql` no SSMS. Selecione **NexoMentorias** na lista de bancos da janela da consulta e execute todo o arquivo.
4. Abra `PII-PW1/docker/sql/areas.sql`, selecione novamente **NexoMentorias** e execute todo o arquivo.
5. Confira se cada execução terminou sem erros antes de continuar.

O `schema.sql` não cria o banco e não contém `USE NexoMentorias`; por isso é necessário selecionar o banco correto antes de executá-lo.

### 3.3. Alternativa: criar o banco e executar os seeders pelo terminal

Se você já executou a seção 3.2, pode pular esta etapa. Com o `sqlcmd` instalado, abra um terminal **dentro de `PII-PW1`** e execute um comando por vez:

```powershell
sqlcmd -S "(localdb)\MSSQLLocalDB" -E -b -Q "IF DB_ID(N'NexoMentorias') IS NULL CREATE DATABASE NexoMentorias;"
sqlcmd -S "(localdb)\MSSQLLocalDB" -E -b -d NexoMentorias -f 65001 -i "App_Data/schema.sql"
sqlcmd -S "(localdb)\MSSQLLocalDB" -E -b -d NexoMentorias -f 65001 -i "docker/sql/areas.sql"
```

Pare e corrija qualquer erro antes de executar o próximo comando. `-E` usa a conta do Windows, `-b` retorna falha em caso de erro SQL e `-f 65001` lê os scripts em UTF-8 para preservar os acentos. Consulte as [opções do sqlcmd na documentação da Microsoft](https://learn.microsoft.com/en-us/sql/tools/sqlcmd/sqlcmd-utility).

### 3.4. Configurar a conexão

Abra `PII-PW1/Web.config`. A conexão `NexoDb` já está configurada para esse LocalDB:

```xml
<connectionStrings>
  <add name="NexoDb"
       providerName="System.Data.SqlClient"
       connectionString="Data Source=(LocalDB)\MSSQLLocalDB;Initial Catalog=NexoMentorias;Integrated Security=True;Connect Timeout=5" />
</connectionStrings>
```

Se você usou esse servidor e esse nome de banco, mantenha o valor existente. Se usar outra instância do SQL Server, ajuste `Data Source` (por exemplo, `.\SQLEXPRESS`) e mantenha `Initial Catalog` igual ao banco em que executou os scripts. Com autenticação integrada, a conta que executa o site precisa ter acesso ao banco.

Mantenha também a configuração do cadastro público:

```xml
<add key="RegistrationUserTypeName" value="aluno" />
```

Não substitua o `Web.config` inteiro pelos trechos acima: edite apenas as entradas correspondentes. A aplicação não cria o banco nem executa os seeders ao iniciar no Visual Studio.

### 3.5. Iniciar o site

1. Abra `PII-PW/PII-PW.sln` no Visual Studio. Se recebeu apenas o site, abra `PII-PW1` como Web Site.
2. Se houver dependências ausentes, restaure os pacotes NuGet. O `packages.config` declara `Microsoft.CodeDom.Providers.DotNetCompilerPlatform` na versão `2.0.1`; preserve também a pasta `Bin` ao compartilhar o site.
3. Defina `Default.aspx` como página inicial.
4. Execute pelo **IIS Express**, com `F5` ou `Ctrl+F5`.
5. Use o endereço aberto pelo Visual Studio. A porta pode variar; o caminho de login é `/Default.aspx` e o de cadastro é `/Cadastro.aspx`.

## 4. Ubuntu — Docker com banco e carga inicial automáticos

O repositório inclui um ambiente local com SQL Server 2022, Mono/FastCGI e Nginx. O uso de Mono para este projeto Web Forms é **experimental**; a compatibilidade das telas precisa ser verificada ao executá-las. O caminho Windows usa o runtime Microsoft.

### 4.1. Pré-requisitos e inicialização

- Linux em processador Intel/AMD x86-64.
- Docker Engine com Docker Compose v2 e daemon em execução.
- Python 3.
- Memória para todos os serviços; o SQL Server precisa de pelo menos 2 GB só para iniciar.

Dentro de `PII-PW1`, execute:

```bash
python3 docker/setup.py
docker compose up --build -d
docker compose ps -a
```

O primeiro comando cria `.env` com uma senha aleatória para o banco, sem exibi-la. Se o arquivo já existir, preserva seu conteúdo. Ao enviar a pasta para outra pessoa, deixe que ela gere o próprio `.env`; a senha do SQL Server não é uma senha de acesso ao site.

O serviço `db-init` aguarda o SQL Server ficar disponível, cria `NexoMentorias` se necessário e executa **schema.sql → areas.sql**. Não é necessário rodar os seeders manualmente nessa primeira inicialização. A aplicação só inicia depois que `db-init` termina com sucesso.

Confira em `docker compose ps -a` se `db`, `app` e `web` estão `healthy`. O estado esperado de `db-init` é **Exited (0)**: ele termina depois de preparar o banco.

Abra **http://localhost:8080/Default.aspx**. A porta pode ser alterada em `NEXO_HTTP_PORT` no `.env`.

No Docker, a conexão é gerada dentro do container. Não é necessário alterar o `Web.config` original para apontar para `db`. O SQL Server não publica uma porta no host; use o console abaixo para acessá-lo.

### 4.2. Reexecutar os seeders e abrir o console SQL

Com `db` em execução e saudável, reexecute a preparação com:

```bash
docker compose run --rm db-init
```

Para consultar o banco ou atribuir perfis às contas:

```bash
docker compose exec db bash /init/console.sh
```

Esse comando já conecta ao banco `NexoMentorias`. Digite os comandos SQL e coloque `GO` em uma linha separada para executá-los. Digite `QUIT` para sair.

### 4.3. Atualizar e parar

Depois de alterar o código, reconstrua a aplicação:

```bash
docker compose up --build -d app web
```

Para parar os serviços preservando o banco:

```bash
docker compose down
```

Os dados ficam no volume `sql-data`. **Não use `docker compose down -v` para uma parada normal: isso apaga o volume do banco.** Alterar a senha no `.env` não altera a senha de uma instância SQL já inicializada; mantenha a credencial existente ou altere-a no SQL Server antes de atualizar o arquivo.

## 5. Criar contas e testar os três perfis

Após iniciar o site por um dos caminhos anteriores:

1. Acesse `/Cadastro.aspx` e crie três contas, por exemplo:
   - `aluno@exemplo.com`
   - `mentor@exemplo.com`
   - `professor@exemplo.com`
2. Escolha suas próprias senhas, de **8 a 128 caracteres**. Todas as contas começam com o perfil `aluno`.
3. No SSMS conectado ao banco usado pelo site, ou no console Docker da seção 4.2, execute o SQL abaixo. Troque os e-mails se cadastrou outros valores:

   ```sql
   USE NexoMentorias;
   GO

   UPDATE u
   SET tbl_user_types_id = t.id
   FROM dbo.tbl_users AS u
   CROSS JOIN dbo.tbl_user_types AS t
   WHERE u.email = N'mentor@exemplo.com'
     AND t.name = N'mentor';
   GO

   UPDATE u
   SET tbl_user_types_id = t.id
   FROM dbo.tbl_users AS u
   CROSS JOIN dbo.tbl_user_types AS t
   WHERE u.email = N'professor@exemplo.com'
     AND t.name = N'professor';
   GO

   SELECT u.name, u.email, t.name AS perfil
   FROM dbo.tbl_users AS u
   INNER JOIN dbo.tbl_user_types AS t ON t.id = u.tbl_user_types_id;
   GO
   ```

4. Cada `UPDATE` deve alterar uma conta. Se alterar zero linhas, confira o e-mail cadastrado e a execução do seeder de perfis.
5. Saia do site e entre novamente depois de alterar o perfil, para renovar a sessão.

As senhas são armazenadas como hash PBKDF2-SHA256. **Não insira senhas em texto puro diretamente em `tbl_users`**, pois o login não as aceita. Use o formulário de cadastro.

| Perfil | Página após o login | Como testar |
| --- | --- | --- |
| Mentor | `MyMentorships.aspx` | Crie uma mentoria com área, data/hora futura e vagas positivas. |
| Aluno | `ViewMentorships.aspx` | Localize a mentoria e faça uma inscrição; confira `MySubscriptions.aspx`. |
| Professor | `AllMentorships.aspx` | Consulte as mentorias e os participantes; confira `Mentors.aspx` e `Students.aspx`. |

Uma listagem inicialmente vazia é esperada: os seeders preparam os perfis e as áreas, e o mentor cadastra os encontros pelo site.

## 6. Conferir o banco e resolver problemas

Execute no banco `NexoMentorias`:

```sql
SELECT DB_NAME() AS banco_atual;
SELECT id, name FROM dbo.tbl_user_types ORDER BY name;
SELECT id, name FROM dbo.tbl_mentorship_types ORDER BY name;
GO
```

Em um banco novo, depois dos dois scripts, devem existir **3 perfis** e **4 áreas**.

| Problema | O que conferir |
| --- | --- |
| Erro de conexão ou banco indisponível | Servidor, nome do banco e permissões na conexão `NexoDb`; no Docker, estado do serviço `db`. |
| Cadastro bloqueado por configuração | Execute `schema.sql` no banco correto e mantenha `RegistrationUserTypeName=aluno`. |
| Nenhuma área disponível para criar mentoria | Execute `docker/sql/areas.sql` no mesmo banco usado pelo site. |
| Conta de mentor/professor continua abrindo como aluno | Confira o resultado do `UPDATE`, saia e faça login novamente. |
| Erro de compilador CodeDom/Roslyn no Windows | Confira o pacote NuGet `Microsoft.CodeDom.Providers.DotNetCompilerPlatform` e os arquivos de `Bin/roslyn`. |
| `sqlcmd` não reconhecido no Windows | Instale a ferramenta e reabra o terminal, ou execute os scripts pelo SSMS. |
| Falha no Docker | Consulte os logs abaixo. `db-init` deve terminar com código 0 antes de a aplicação iniciar. |

```bash
docker compose logs --tail=100 db db-init app web
```

Este guia descreve a execução local. Detalhes adicionais de integração e funcionamento estão em [`INTEGRACAO.txt`](INTEGRACAO.txt).
