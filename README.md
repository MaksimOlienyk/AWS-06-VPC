# 6. VPC з публічною та приватною підмережами

Перед запуском потрібні AWS CLI v2, Terraform та авторизований AWS-профіль. Виберіть профіль через `AWS_PROFILE`. Регіон за замовчуванням — `us-east-1`.

```sh
terraform init
terraform apply
```

## Схема мережі

```mermaid
flowchart LR
    internet((Інтернет)) --- igw[Internet Gateway]
    subgraph vpc["VPC 10.40.0.0/16"]
        igw --- publicrt["Public route table · 0.0.0.0/0 до IGW"]
        publicrt --- publicsub["Public subnet · 10.40.0.0/24"]
        privatert["Private route table · лише local"] --- privatesub["Private subnet · 10.40.1.0/24"]
    end
```

У VPC Console відкрийте Resource map для ідентифікатора з `terraform output -raw vpc_id` і зробіть знімок. Для обох route tables зробіть окремі знімки вкладки **Routes**. Публічна таблиця має маршрут `0.0.0.0/0` до IGW, приватна — локальний маршрут VPC.

## Видалення ресурсів

Після демонстрації виконайте `terraform destroy` у цьому каталозі. Виконуйте команду лише для стану цього навчального проєкту.

## Підтвердження роботи

- [Публічна таблиця у VPC Console](evidence/public-routes.png)
- [Приватна таблиця у VPC Console](evidence/private-routes.png)
- [Обидві таблиці через CLI](evidence/routes-cli.png)
- [VPC у консолі AWS](evidence/vpc-console.png)
