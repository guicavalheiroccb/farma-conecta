# FarmaConecta Demo

<p align="center">
  <img src="docs/images/farmaconecta-overview.png" alt="Visão geral do FarmaConecta" width="100%">
</p>

<p align="center">
  <strong>Plataforma demonstrativa para farmácias com atendimento digital, consulta de estoque e Machine Learning aplicado à classificação de intenções.</strong>
</p>

<p align="center">
  <img alt="Python" src="https://img.shields.io/badge/Python-3.11%2B-3776AB?logo=python&logoColor=white">
  <img alt="FastAPI" src="https://img.shields.io/badge/FastAPI-0.115-009688?logo=fastapi&logoColor=white">
  <img alt="SQLite" src="https://img.shields.io/badge/SQLite-local-003B57?logo=sqlite&logoColor=white">
  <img alt="Machine Learning" src="https://img.shields.io/badge/ML-TF--IDF%20%2B%20Regress%C3%A3o%20Log%C3%ADstica-F7931E">
  <img alt="Testes" src="https://img.shields.io/badge/testes-18%20aprovados-success">
</p>

## Sobre o projeto

O **FarmaConecta** foi criado para demonstrar como uma farmácia de pequeno porte pode oferecer uma experiência digital simples sem depender de respostas manuais para todas as consultas.

O cliente consegue pesquisar produtos, consultar preço e disponibilidade e solicitar a separação para retirada. A equipe utiliza um painel administrativo para acompanhar estoque, movimentações, solicitações, métricas e o funcionamento do assistente virtual.

O projeto não utiliza uma IA generativa respondendo livremente sobre saúde. As respostas do chatbot seguem blocos aprovados e regras críticas possuem prioridade sobre o modelo de Machine Learning.

> **Aviso:** todos os produtos, preços, estoques, endereços e telefones desta versão são fictícios. Esta aplicação é uma demonstração técnica e não substitui orientação farmacêutica ou médica.

## Problema que a solução resolve

Em farmácias pequenas, perguntas repetidas como “tem dipirona?”, “qual é o telefone?” e “vocês aceitam Pix?” consomem tempo da equipe. Ao mesmo tempo, respostas automáticas sobre medicamentos precisam respeitar limites de segurança.

O FarmaConecta combina:

- atendimento digital para dúvidas frequentes;
- consulta de estoque atualizada;
- encaminhamento para atendimento humano quando necessário;
- revisão manual de perguntas não entendidas;
- treinamento supervisionado do classificador de intenções;
- regras fixas para impedir respostas inadequadas sobre saúde.

## Funcionalidades

### Portal do cliente

- busca de medicamentos e produtos;
- consulta de preço e disponibilidade;
- categorias e produtos em destaque;
- solicitação de separação para retirada;
- contato direto com a farmácia;
- interface responsiva e instalável como PWA.

### Painel administrativo

- cadastro e edição de produtos;
- controle de estoque mínimo e validade;
- auditoria de movimentações;
- acompanhamento das solicitações de retirada;
- importação e exportação de produtos por CSV;
- prévia da importação e relatório de erros;
- dashboard com métricas operacionais;
- histórico do chat e feedback dos usuários;
- fila de perguntas não entendidas para revisão humana.

### NLP e Machine Learning

- blocos de atendimento editáveis pelo painel;
- exemplos reais de perguntas associados a cada intenção;
- classificação local usando **TF-IDF** e **Regressão Logística**;
- confiança mínima configurável;
- teste de frases diretamente no painel;
- fallback quando não existe confiança suficiente;
- retreinamento do modelo após revisão dos exemplos.

### Segurança aplicada ao assistente

Regras críticas são executadas antes do Machine Learning. O assistente não deve fornecer respostas livres sobre:

- emergências;
- diagnóstico;
- dose ou posologia;
- indicação de medicamentos;
- uso por gestantes, crianças ou idosos;
- situações que exigem orientação profissional.

## Imagens do sistema

<table>
  <tr>
    <td width="68%"><img src="docs/images/portal-home.png" alt="Página inicial do portal"></td>
    <td width="32%"><img src="docs/images/chat-assistant.png" alt="Assistente virtual do FarmaConecta"></td>
  </tr>
</table>

## Tecnologias utilizadas

| Área | Tecnologias |
| --- | --- |
| Backend | Python, FastAPI e Uvicorn |
| Banco de dados | SQLite |
| Machine Learning | scikit-learn, TF-IDF e Regressão Logística |
| Frontend | HTML, CSS e JavaScript |
| Validação | Pydantic |
| Aplicação instalável | PWA, manifest e service worker |
| Testes | Pytest e HTTPX |

## Estrutura principal

```text
app/
├── main.py                 # Inicialização da aplicação
├── config.py               # Configurações locais
├── database.py             # Schema SQLite e dados demonstrativos
├── demo_content.py         # Conteúdo inicial fictício
├── schemas.py              # Validação com Pydantic
├── routers/
│   ├── public.py           # Portal, produtos, chat e solicitações
│   └── admin.py            # Painel administrativo, CSV e ML
├── services/
│   ├── analytics.py        # Métricas agregadas
│   ├── chat.py             # Regras conversacionais e segurança
│   ├── csv_products.py     # Importação e exportação CSV
│   ├── inventory.py        # Auditoria de estoque
│   ├── ml_intents.py       # Treinamento e inferência local
│   ├── product_imports.py  # Prévia e aplicação das importações
│   ├── products.py         # Busca e apresentação dos produtos
│   └── text.py             # Normalização de texto
└── static/                  # Interface web, ícones e PWA
```

## Executar no Windows

### Forma mais simples

1. Baixe ou clone o repositório.
2. Abra a pasta do projeto.
3. Execute `start_windows.bat`.
4. Acesse o portal em `http://127.0.0.1:8000`.
5. Acesse o painel em `http://127.0.0.1:8000/admin`.

A senha local demonstrativa inicial é:

```text
demo2026
```

Na primeira execução, o script cria automaticamente o ambiente virtual, instala as dependências, copia `.env.example` para `.env` e cria o banco SQLite local.

Para desenvolvimento com recarregamento automático, execute:

```text
run_dev_windows.bat
```

## Executar no Linux ou macOS

```bash
chmod +x start_linux.sh
./start_linux.sh
```

## Executar manualmente

```bash
python -m venv .venv
```

No Windows:

```bash
.venv\Scripts\activate
```

No Linux ou macOS:

```bash
source .venv/bin/activate
```

Depois:

```bash
python -m pip install -r requirements.txt
cp .env.example .env
python -m uvicorn app.main:app --reload
```

## Rodar os testes

```bash
python -m pip install -r requirements-dev.txt
pytest -q
```

A versão atual foi verificada com **18 testes automatizados aprovados**, cobrindo chat, segurança, CSV, auditoria de estoque, métricas, dataset e treinamento do modelo.

## Importar produtos por CSV

O painel permite importar produtos usando arquivos CSV. Exemplos prontos estão disponíveis em:

```text
examples/modelo-importacao-produtos.csv
examples/produtos-demo-60.csv
examples/produtos-demo-2000.csv
```

O sistema limita o tamanho do arquivo, valida as linhas, apresenta uma prévia antes da confirmação e registra as movimentações de estoque.

## Arquivos que não devem ser enviados ao GitHub

O `.gitignore` já impede o envio de:

- `.env`;
- ambiente virtual `.venv`;
- bancos SQLite locais;
- modelos treinados `.joblib`;
- caches do Python;
- logs, exportações e uploads locais.

Para gerar um novo ZIP público limpo:

```bash
python scripts/package_public.py
```

## Limites da versão demonstrativa

A autenticação administrativa desta demo é propositalmente simples e foi criada apenas para execução local. Antes de utilizar uma versão semelhante em produção, seriam necessários autenticação real, HTTPS, controle de permissões, proteção contra abuso, adequação à LGPD e validação das obrigações sanitárias e fiscais aplicáveis.

## Documentação adicional

- [`docs/SECURITY.md`](docs/SECURITY.md): limites e cuidados de segurança;
- [`docs/ESTRUTURA.md`](docs/ESTRUTURA.md): fluxos principais do sistema;
- [`docs/ML_V9.md`](docs/ML_V9.md): melhorias da versão atual;
- [`docs/COMO_PUBLICAR_NO_GITHUB.md`](docs/COMO_PUBLICAR_NO_GITHUB.md): passo a passo para publicar este projeto.

---

Desenvolvido por **Guilherme Cavalheiro** como projeto de portfólio com foco em Python, automação e Machine Learning aplicado.
