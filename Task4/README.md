# Задание 4. Облачная инфраструктура и Terraform

В этом задании описана базовая облачная инфраструктура для новой архитектуры "Будущего 2.0".

Инфраструктура разворачивается в **Yandex Cloud** через Terraform-провайдер `yandex-cloud/yandex`.

## Диаграмма

Диаграмма автоматизации: [deployment-diagram.png](deployment-diagram.png).

Исходник диаграммы: [deployment-diagram.puml](deployment-diagram.puml).

![Диаграмма автоматизации развертывания](deployment-diagram.png)

## Terraform-файлы

- [main.tf](main.tf) - основные ресурсы.
- [variables.tf](variables.tf) - переменные.
- [outputs.tf](outputs.tf) - вывод значений после создания.
- [terraform.tfvars](terraform.tfvars) - пример значений переменных.
- [justification.md](justification.md) - обоснование выбора ресурсов.

## Что важно перед запуском

В `terraform.tfvars` сейчас указаны мои реквизиты Yandex Cloud, которые были получены для обучения и проверки этого задания:

- `cloud_id`;
- `folder_id`;
- `ssh_public_key`;
- `analytics_bucket_name`.

Они нужны только для тестового запуска. Если проект будет запускаться в другом облаке, каталоге или под другим пользователем, эти значения нужно заменить на свои.


## Команды для проверки

```bash
terraform init
terraform plan
terraform apply
```

Команда `terraform apply` была выполнена успешно.

Результат выполнения: [apply-result.md](apply-result.md).

Скриншот результата: [apply-result.png](apply-result.png).

![Результат terraform apply](apply-result.png)
