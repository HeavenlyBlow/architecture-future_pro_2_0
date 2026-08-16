# Task 2. CI/CD и удалённое состояние

Terraform использует переиспользуемый модуль из `Task1Advanced/modules/vm`. Состояние хранится в Yandex Object Storage через S3-backend, отдельно для каждого окружения:

- `future-2-0/dev/terraform.tfstate`;
- `future-2-0/stage/terraform.tfstate`;
- `future-2-0/prod/terraform.tfstate`.

Параметр `use_lockfile` защищает состояние от одновременной записи. Сервисному аккаунту нужны чтение и запись state, а также чтение, запись и удаление файла `.tflock`. 
На бакете следует включить versioning, чтобы можно было восстановить предыдущую версию состояния.

## Настройка хранилища

В GitHub нужно создать Environments `dev`, `stage` и `prod`, а внутри каждого задать:

| Тип | Имя | Назначение |
|---|---|---|
| Environment variable | `TF_STATE_BUCKET` | Имя S3-бакета выбранного окружения |
| Secret | `AWS_ACCESS_KEY_ID` | Статический ключ для Object Storage |
| Secret | `AWS_SECRET_ACCESS_KEY` | Секрет статического ключа |
| Secret | `YC_TOKEN` | Токен сервисного аккаунта Yandex Cloud |
| Secret | `YC_CLOUD_ID` | ID облака |
| Secret | `YC_FOLDER_ID` | ID каталога |

Публичный ключ и ID подсети нужно заменить в `envs/*.tfvars`.

## Pipeline

Файл `.github/workflows/terraform.yml` выполняет:

1. `terraform fmt -check` и `terraform validate` при pull request.
2. `terraform init` с удалённым backend и `terraform plan` при ручном запуске.
3. Повторный `plan` и `terraform apply` только при выборе операции `apply`.

Для `stage` и `prod` настраиваются required reviewers. `Plan` также использует выбранный Environment, поэтому credentials и состояние разных окружений не смешиваются. Перед `apply` GitHub создаёт отдельное защищённое deployment-задание.

Локальный `plan` без сохранения состояния на диске:

```bash
cd Task2Advanced
export AWS_ACCESS_KEY_ID="..."
export AWS_SECRET_ACCESS_KEY="..."
terraform init -backend-config="bucket=..." -backend-config="key=future-2-0/dev/terraform.tfstate"
terraform plan -var-file=envs/dev.tfvars
```
