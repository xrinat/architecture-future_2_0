# Результат terraform apply

Команда `terraform apply` была выполнена успешно.

Итог из терминала:

```text
Apply complete! Resources: 13 added, 0 changed, 0 destroyed.
```

Основные outputs:

```text
analytics_bucket_name = "future-20-analytics-data"
private_subnet_id     = "e9b05in13jou1r71j23e"
public_subnet_id      = "e9b4e6r0p3na2o4pqhd4"

vm_private_ips = {
  "analytics"   = "10.10.2.10"
  "gateway"     = "10.10.1.33"
  "integration" = "10.10.2.30"
}

vm_public_ips = {
  "analytics"   = ""
  "gateway"     = "111.88.248.53"
  "integration" = ""
}
```

Скриншот результата нужно сохранить рядом с этим файлом:

```text
Task4/apply-result.png
```

Ссылка на скриншот: [apply-result.png](apply-result.png).

![Результат terraform apply](apply-result.png)
