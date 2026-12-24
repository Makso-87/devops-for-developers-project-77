# Инфраструктура как код

[![hexlet-check](https://github.com/Makso-87/devops-for-developers-project-77/actions/workflows/hexlet-check.yml/badge.svg)](https://github.com/Makso-87/devops-for-developers-project-77/actions)

Автоматизация создания инфраструктуры проекта через Terraform и Ansible

Учебный проект Хекслета: https://ru.hexlet.io/programs/devops-for-developers
Как это должно работать: https://asciinema.org/a/aeg7afREm5TJHn9PT0S465lEa

## Развёрнутое приложение
https://maksodas.ru/

## Стек

- Terraform
- Ansible
- Docker
- Make

## Требования к системе

Необходимы установленные программы:
- ОС Ubuntu 24 или выше
- Terraform версии 1.17 или выше
- Ansible версии 2 и выше
- Docker с Compose версии 2 и выше
- Make версии 4 и выше
- CLI Yandex Cloud версии 1 и выше

## Установка

<!-- Опишите установку: клонирование, зависимости, переменные окружения -->

```bash
git clone https://github.com/Makso-87/devops-for-developers-project-77.git
cd devops-for-developers-project-77
```

## Команды

#### Обновление токена Yandex Cloud и генерация файлов с переменными Terraform
```bash
make token
```
#### Обновление токена Yandex Cloud, установка зависимостей Ansible и инициализация Terraform
```bash
make init
```
#### Подготовка плана Terraform
```bash
make plan
```
#### Применение плана Terraform и создание инфраструктуры в облаке Yandex Cloud
```bash
make provision
```
#### Развертывание и запуск приложения на серверах
```bash
make deploy
```
#### Выполнение всех шагов развертывания последовательно
```bash
make setup
```
#### Уничтожение всей инфраструктуры
```bash
make destroy
```
#### Шифрование файлов, по умолчанию шифрует все файлы по адресу ./ansible/host_vars/localhost/*.yml, принимает произвольный адрес в ARGS
```bash
make encrypt-vars
```
###### Пример с аргументами
```bash
make encrypt-vars ARGS='./group_vars/all/vault.yml'
```
#### Расшифровка файлов, по умолчанию дешифрует все файлы по адресу ./ansible/host_vars/localhost/*.yml, принимает произвольный адрес в ARGS
```bash
make decrypt-vars
```
###### Пример с аргументами
```bash
make decrypt-vars ARGS='./group_vars/all/vault.yml'
```
#### Редактирование зашифрованного файла vault.yml
```bash
make edit-vault
```

## Порядок развертывания приложения
1. Обновить токен Yandex Cloud, сгенерировать переменные Terraform, установить зависимости Ansible и инициализировать Terraform
```bash 
make init
```
2. Развернуть инфраструктуру 
```bash
make provision
```
3. Развернуть приложение на серверах 
```bash
make deploy
```

## Порядок удаления инфраструктуры
1. Удалить инфраструктуру
```bash 
make tf-destroy
```
2. Проверить состояние инфраструктуры
```bash
make tf-state
```
3. Удалить бакет и другие ресурсы облака, созданные через консоль Yandex Cloud, а не с помощью Terraform

## Использование

<!-- Добавьте примеры запуска и запись asciinema — именно это смотрит работодатель -->

---

<details>
<summary>Автоматические тесты Хекслета</summary>

Тесты запускаются на каждый коммит. За запуск отвечает файл `.github/workflows/hexlet-check.yml` — не удаляйте и не переименовывайте ни его, ни репозиторий.

</details>

## Заметки
Значение символов "+", "-", "~", "-/+"
+ \+ означает создание нового ресурса
+ \- означает удаление существующего ресурса
+ ~ означает изменение существующего ресурса без удаления
+ -/+ означает сначала удаление существующего ресурса, а потом создание нового с тем же именем

При создании ресурсов в пустом облаке все ресурсы бали помечены "+"

Перед внесением изменения в виртуальную машину - добавление описания plan показал знак "+" для поля description ВМ и знак "~" для самой ВМ.

После этого я применил изменения командой terraform apply

Далее я изменил описание ВМ, на этот раз plan показал знак "~" для поля description ВМ и для самой ВМ.

Далее я удалил группы безопасности у балансера, plan показал знак "-" для id группы безопасности в поле security_group_ids, для поля security_group_ids и для самого балансера показал знак "~".

Далее я снова добавил группу безопасности балансеру, plan показал знак "+" для id группы безопасности в поле security_group_ids, для поля security_group_ids и для самого балансера показал знак "~".

После того как все изменения были приняты, выполнение команды terraform plan выдало сообщение "No changes. Your infrastructure matches the configuration", выполнение команды terraform apply выдало то же самое сообщение.


## О Хекслете

[Хекслет](https://ru.hexlet.io/) — школа программирования: авторские программы обучения с практикой, поддержкой наставников и реальными проектами, которые остаются в резюме. Этот репозиторий — один из таких проектов.
