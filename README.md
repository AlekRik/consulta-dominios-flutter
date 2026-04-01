# Consulta de Domínios .BR (BrasilAPI)

Este é um aplicativo mobile desenvolvido em **Flutter** que consome a [BrasilAPI](https://brasilapi.com.br/docs#tag/REGISTRO-BR) para consultar informações sobre domínios brasileiros registrados no Registro.br. 

## 🎯 Objetivo do Projeto
Atender aos requisitos da Atividade Prática, permitindo que o usuário informe um domínio e visualize o seu status, data de expiração, hosts vinculados e sugestões de nomes disponíveis.

## 🛠️ Tecnologias Utilizadas
* **Flutter & Dart**
* **Arquitetura MVVM** (Model - View - ViewModel)
* **[Dio](https://pub.dev/packages/dio)** para requisições HTTP (Consumo da API).
* **[Provider](https://pub.dev/packages/provider)** para o gerenciamento de estado.

## 📂 Estrutura do Projeto (MVVM)
* `models/`: Contém a classe `DomainModel` responsável por mapear o JSON da API e interpretar os códigos de status de `0` a `10`.
* `services/`: Contém o `ApiService` utilizando o Dio para realizar a requisição `GET /registrobr/v1/{domain}`.
* `viewmodels/`: Contém `DomainViewModel`, que processa a lógica de negócio, controla o indicador de carregamento e notifica a View sobre as atualizações.
* `views/`: Contém a interface do usuário `HomeView`.