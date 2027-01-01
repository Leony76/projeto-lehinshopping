# 🛍️ Lehinshoppin'

O **Lehinshoppin'** é uma aplicação web de comércio virtual desenvolvida com React e Laravel. A plataforma permite que usuários explorem produtos, acompanhem seus próprios anúncios, avaliem itens, utilizem uma carteira virtual e participem da construção do catálogo por meio de sugestões. Administradores podem moderar essas sugestões e disponibilizar produtos para venda.

## 📌 Funcionalidades

**🔐 Autenticação e conta**

- Cadastro de novos usuários com nome, e-mail e senha.
- Login e recuperação de senha por e-mail.
- Exibição e gerenciamento dos dados da conta.
- Área de configurações com dados pessoais, segurança e endereço.
- Usuários comuns recebem R$ 1.000.000,00 de saldo inicial na carteira ao se cadastrarem.
- A conta de administrador possui permissões específicas de gerenciamento.

**🏠 Página inicial**

- Exibição de produtos em destaque.
- Apresentação de avaliações recentes feitas pela comunidade.
- Acesso rápido às principais áreas da loja.

**🛒 Produtos e catálogo**

- Listagem dos produtos disponíveis para consulta.
- Busca por nome e filtro por categoria.
- Opções de filtro avançado.
- Cartões com imagem, nome, categoria, data de cadastro, preço, avaliação e informações relacionadas ao produto.
- Acesso à página de detalhes de cada produto.

**⭐ Avaliações**

- Usuários podem avaliar produtos por meio de estrelas e escrever comentários.
- As avaliações ficam associadas aos produtos e aos usuários que as publicaram.
- A comunidade pode interagir com avaliações por meio de votos positivos ou negativos.
- O site apresenta a média/nota e a quantidade de avaliações dos produtos.

**👤 Meus produtos**

- Área para consultar os produtos associados ao usuário.
- Exibição de informações como imagem, categoria, quantidade e valores.
- Acesso às informações individuais dos produtos.

**➕ Cadastro de produtos**

- Usuários podem cadastrar produtos informando nome, categoria, descrição, quantidade, preço e imagem.
- A imagem selecionada pode ser visualizada antes do envio.
- O produto cadastrado passa a integrar a área de produtos do usuário.

**💡 Sugestões da comunidade**

- Usuários cadastrados podem enviar sugestões de novos produtos e sugestões de adição/melhoria para a plataforma.
- As sugestões de produtos são encaminhadas para análise administrativa.
- Administradores podem adicionar sugestões próprias e aceitar ou recusar sugestões enviadas por usuários.
- Quando uma sugestão de produto é aceita, ela passa a constar entre as sugestões aceitas. O administrador pode, posteriormente, cadastrá-la como um produto efetivamente disponível para venda.

**💳 Carteira e carrinho**

- A aplicação apresenta a carteira virtual do usuário.
- O carrinho permite visualizar os produtos adicionados.
- O saldo e as informações relacionadas às compras são apresentados na interface.

**Observação:** o saldo inicial de R$ 1.000.000,00 é um crédito virtual de demonstração da plataforma, não um valor monetário real.

## 🧰 Tecnologias utilizadas

**Front-end**

- React 19
- TypeScript
- Vite
- React Router 7
- Tailwind CSS 4
- Axios
- React Icons

**Back-end**

- PHP 8.2+
- Laravel 11
- Laravel Sanctum
- Laravel Tinker
- Cloudinary Laravel
- Doctrine DBAL

**Banco de dados e infraestrutura**

- SQLite
- Docker
- Docker Compose

## 📁 Organização do projeto

A estrutura principal considerada neste guia é:

```
projeto-shopping-online/
├── backend/                 # API Laravel
│   ├── app/
│   ├── database/
│   ├── routes/
│   ├── .env.example
│   └── ...
├── frontend/                # Aplicação React
│   ├── src/
│   ├── .env.example         # Se existente; pode ser criado manualmente
│   └── ...
└── docker-compose.yml
```

Os comandos abaixo consideram que o terminal está na pasta raiz do repositório, onde está o docker-compose.yml.

## 🛡️ Acesso administrativo

O projeto possui uma conta administrativa previamente configurada, que permite acessar as funcionalidades exclusivas de gerenciamento da plataforma.

Para entrar como administrador, utilize as seguintes credenciais:

| Campo | Credencial |
|---|---|
| E-mail | `admin@gmail.com` |
| Senha | `12345678` |

Após acessar a aplicação com essas credenciais, será possível utilizar as funcionalidades disponíveis para administradores, como o gerenciamento de produtos e a análise de sugestões enviadas pelos usuários.

## 🚀 Como executar com Docker

**Pré-requisitos**

- Docker Desktop (Windows/macOS) ou Docker Engine.
- Docker Compose.

**1. Clone o repositório**

```
git clone https://github.com/Leony76/projeto-lehinshopping/tree/production-developer
cd projeto-shopping-online
```

**2. Prepare o banco SQLite**

O projeto utiliza SQLite. Crie o arquivo do banco caso ele ainda não exista.

Windows PowerShell:

```
New-Item -ItemType File -Force .\backend\database\database.sqlite
```

Linux/macOS:

```
touch backend/database/database.sqlite
```

**3. Suba os containers**

Na raiz do projeto:

```
docker compose up -d --build
```

O Compose disponibiliza:

- Front-end: http://localhost:5173
- API Laravel: http://localhost:8000

**4. Instale as dependências e prepare o Laravel**

Caso os volumes nomeados backend_vendor e frontend_node_modules estejam vazios na primeira execução, instale as dependências dentro dos containers:

```
docker compose exec backend composer install
docker compose exec frontend npm install
```

Gere a chave da aplicação:

```
docker compose exec backend php artisan key:generate
```

Execute as migrations:

```
docker compose exec backend php artisan migrate
```

Execute os seeders:

```
docker compose exec backend php artisan db:seed
```

**5. Acesse a aplicação**

Abra http://localhost:5173 no navegador.
Comandos úteis do Docker

Ver o estado dos containers

```
docker compose ps
```

Acompanhar os logs

```
docker compose logs -f
```

Acompanhar apenas os logs do back-end

```
docker compose logs -f backend
```

Acompanhar apenas os logs do front-end

```
docker compose logs -f frontend
```

Parar os containers

```
docker compose down
```

Parar e recriar as imagens

```
docker compose up -d --build
```

Executar comandos Artisan

```
docker compose exec backend php artisan COMANDO
```

Abrir um terminal no container do back-end

```
docker compose exec backend sh
```

Para apagar também os volumes nomeados (dependências instaladas nos containers), use: 

```
docker compose down -v
```

**Atenção:** não utilize essa opção se o projeto passar a armazenar dados persistentes nesses volumes e você quiser preservá-los.

## 🖥️ Como executar manualmente (sem Docker)

**Pré-requisitos**

Instale na máquina:

- PHP 8.2 ou superior.
- Composer.
- Node.js e npm.
- Extensões PHP exigidas pelo Laravel e pelo driver SQLite, incluindo pdo_sqlite e sqlite3.
- Git.

**1. Clone o repositório**

```
git clone https://github.com/Leony76/projeto-lehinshopping/tree/production-developer
cd projeto-shopping-online
```

**2. Configure o back-end**

Entre na pasta do Laravel:

```
cd backend
Instale as dependências:
composer install
```

Crie o arquivo de ambiente:

Windows PowerShell:

```
Copy-Item .env.example .env
```

Linux/macOS:

```
cp .env.example .env
```

Gere a chave da aplicação:

```
php artisan key:generate
```

Crie o arquivo SQLite, caso ainda não exista:

Windows PowerShell:

```
New-Item -ItemType File -Force .\database\database.sqlite
```

Linux/macOS:

```
touch database/database.sqlite
```

No arquivo backend/.env, configure o banco de dados para SQLite. Por exemplo:

```
DB_CONNECTION=sqlite
DB_DATABASE=database/database.sqlite
```

Se a configuração local exigir um caminho absoluto, informe o caminho completo do arquivo database.sqlite.

Execute as migrations:

```
php artisan migrate
```

Execute os seeders:

```
php artisan db:seed
```

Inicie a API:

```
php artisan serve --host=127.0.0.1 --port=8000
```

A API ficará disponível em http://localhost:8000. Mantenha esse terminal aberto.

**3. Configure o front-end**

Abra outro terminal na raiz do repositório e entre na pasta frontend:

```
cd frontend
```

Instale as dependências:

```
npm install
```

Crie frontend/.env (ou ajuste o arquivo de ambiente já existente) com a URL da API:

```
VITE_API_URL=http://localhost:8000/api
```

Inicie o Vite:

```
npm run dev -- --host 127.0.0.1
```

Acesse http://localhost:5173. Mantenha esse segundo terminal aberto também.

## ☁️ Configuração de imagens com Cloudinary

O projeto utiliza o pacote cloudinary-labs/cloudinary-laravel para integração com o Cloudinary. Para que os recursos de envio e armazenamento de imagens funcionem, configure as credenciais da sua própria conta no arquivo backend/.env, de acordo com os nomes de variáveis utilizados em config/cloudinary.php e na configuração do projeto.

Não publique credenciais, chaves ou segredos no repositório. Em ambiente Docker, as variáveis necessárias também precisam ser disponibilizadas ao container do back-end.

## 🔧 Configurações importantes

**CORS**

O front-end e o back-end rodam em origens diferentes durante o desenvolvimento. A origem do front-end deve estar autorizada na configuração de CORS do Laravel.

No Compose fornecido, a variável utilizada é:

```
CORS_ALLOWED_ORIGINS=http://localhost:5173
```

Na execução manual, confira a configuração de CORS do back-end e permita http://localhost:5173.

**URL da API**

O front-end utiliza a variável VITE_API_URL para identificar a API:

```
VITE_API_URL=http://localhost:8000/api
```

Depois de alterar variáveis VITE_, reinicie o servidor Vite para que as mudanças sejam aplicadas.

**Conta de administrador**

As permissões administrativas são diferentes das permissões de um usuário comum. A forma de criar ou promover uma conta de administrador depende da implementação de autorização e dos seeders do projeto. Não presuma que o cadastro público cria uma conta administrativa.

## 🧪 Scripts disponíveis

**Front-end (frontend/)**

```
npm run dev             # Inicia o servidor de desenvolvimento
npm run build           # Verifica os tipos TypeScript e gera a build
npm run lint            # Executa o ESLint
npm run preview         # Visualiza localmente a build gerada
```

**Back-end (backend/)**

```
php artisan serve       # Inicia o servidor local do Laravel
php artisan migrate     # Executa as migrations
php artisan db:seed     # Executa os seeders
php artisan test        # Executa os testes
```

## ⚠️ Observações

- O primeiro acesso após clonar o repositório exige a configuração do ambiente e a execução das migrations.
- O banco SQLite precisa existir e estar acessível para o usuário/processo que executa o Laravel.
- O envio de imagens depende de credenciais válidas e da configuração correta do Cloudinary.
- O saldo da carteira é fictício e destinado ao funcionamento da aplicação.
- Não versione o arquivo .env, credenciais do Cloudinary ou outros segredos.
- Se uma porta estiver ocupada, ajuste o mapeamento no docker-compose.yml ou encerre o processo que a estiver utilizando.

## 👨‍💻 Autor

**Leony Leandro Barros**

Projeto desenvolvido para fins de estudo e prática de desenvolvimento web full stack.
