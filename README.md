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

#### Установка зависимостей  
```bash
make install-deps
```
#### Запуск приложения локально
```bash
make run
```
#### Обновление токена Yandex Cloud
```bash
make token
```
#### Генерация файлов с переменными Terraform
```bash
make gen-tf-vars
```
#### Инициализация Terraform
```bash
make tf-init
```
#### Подготовка плана Terraform
```bash
make tf-plan
```
#### Применение плана Terraform и создание инфраструктуры в облаке Yandex Cloud
```bash
make tf-apply
```
#### Удаление созданной инфраструктуры
```bash
make tf-destroy
```
#### Проверка состояния инфраструктуры
```bash
make tf-state
```
#### Подготовка данных для Ansible на основе созданной Terraform инфраструктуры
```bash
make data-deploy
```
#### Установка на серверах компонентов, необходимых для запуска приложения  
```bash
make prepare
```
#### Развертывание и запуск приложения на серверах
```bash
make deploy
```
#### Проверка работоспособности приложения снаружи через http
```bash
make check <APP_URL>
```
#### Шифрование файлов, по умолчанию шифрует все файлы по адресу ./ansible/host_vars/localhost/*.yml, принимает произвольный адрес в ARGS
```bash
make encrypt-vars
```
###### Пример с аргументами
```bash
make encrypt-vars ARGS='./ansible/group_vars/all/vault.yml'
```
#### Расшифровка файлов, по умолчанию дешифрует все файлы по адресу ./ansible/host_vars/localhost/*.yml, принимает произвольный адрес в ARGS
```bash
make decrypt-vars
```
###### Пример с аргументами
```bash
make decrypt-vars ARGS='./ansible/group_vars/all/vault.yml'
```
#### Редактирование зашифрованного файла vault.yml
```bash
make edit-vault
```

## Порядок развертывания приложения
1. Установить зависимости Ansible 
```bash 
make install-deps
```
2. Получить токен Yandex Cloud 
```bash
make token
```
3. Генерация переменных Terraform 
```bash
make gen-tf-vars
```
4. Инициализация Terraform с установкой зависимостей 
```bash
make tf-init
```
5. Разворачивание инфраструктуры 
```bash
make tf-apply
```
6. Генерация значения переменных для развертывания приложения с Ansible 
```bash
make data-deploy
```
7. Подготовка серверов 
```bash
make prepare
```
8. Развертывание приложения на серверах 
```bash
make deploy
```
9. Проверка доступности приложения 
```bash
make check https://maksodas.ru/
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
