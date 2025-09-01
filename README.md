# AgroConect

## Passos para executar o projeto Django:

1. Crie um ambiente virtual: ```python -m venv venv``` ou ```virtualenv venv```
   
2. Ative seu ambiente virtual:
  - **Windows**: ```venv\Scripts\activate```
  - **Linux**: ```source venv/bin/activate```
    
3. Instale as dependências do projeto: ```pip install -r requirements.txt```

4. Faça as migrações necessárias: ```python manage.py migrate```
   
5. Crie o seu super usuário: ```python manage.py createsuperuser```
  - Adicione um email. Ex.:`usuario@xpto.com`  
  - Adicione uma senha. Ex.: `senha123`

6. Execute o servidor: ```python manage.py runserver```

## Acesso ao Projeto
   
- Visualize o sistema em: http://localhost:8000 ou http://127.0.0.1:8000
   
- Acesse o painel administrativo do Django: http://localhost:8000/admin ou http://127.0.0.1:8000/admin

## Funcionalidades

Você pode cadastrar vendedores, produtos, categorias e outros itens tanto pela interface do sistema quanto pelo painel administrativo do Django.


