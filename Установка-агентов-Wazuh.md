Установка агента Wazuh выполняется в два этапа: собственно установка и регистрация агента на сервере. Вы можете устанавить агента на компьютеры с операционными системами Linux, Mac OS X, Solaris, Windows. Я не рекомендую использовать Wazuh-agent на Windows, поскольку он не умеет обрабатывать логи событий на русской версии этой операционной системы. Если вы хотите иметь OSSEC HostIDS на Windows, вам следует использовать "родной" агент OSSEC (декодеры и наборы правил Wazuh будут с ним работать). Смотрите подробнее [OSSEC агент на русской Windows](OSSEC-агент-на-русской-Windows). 

Вы можете использовать центральный репозиторий Wazuh или загрузить пакеты для нужных ОС локально. В последнем случае вы можете загрузить пакеты из [Wazuh Packages List](https://documentation.wazuh.com/current/installation-guide/packages-list/index.html)

### Установка и регистрация агента на Debian-подобных Linux
        cd /tmp
        # скачиваем пакет и устанавливаем его
        wget https://packages.wazuh.com/3.x/apt/pool/main/w/wazuh-agent/wazuh-agent_3.2.0-1_amd64.deb
        dpkg -i wazuh-agent_3.2.0-1_amd64.deb
        # корректируем конфиг, указываем в нем адрес сервера
        sed -i 's/MANAGER_IP/littlebeat/' /var/ossec/etc/ossec.conf
        # Регистрируем агента на сервере
        /var/ossec/bin/agent-auth -m littlebeat
        # запускаем агента
        /var/ossec/bin/ossec-control restart

### Установка на CentOS
        sudo su
        cat > /etc/yum.repos.d/wazuh.repo <<\EOF
        [wazuh_repo]
        gpgcheck=1
        gpgkey=https://packages.wazuh.com/key/GPG-KEY-WAZUH
        enabled=1
        name=CentOS-$releasever - Wazuh
        baseurl=https://packages.wazuh.com/yum/el/$releasever/$basearch
        protect=1
        EOF
        yum install wazuh-agent
        exit

### Установка на RHEL
        sudo su
        cat > /etc/yum.repos.d/wazuh.repo <<\EOF
        [wazuh_repo]
        gpgcheck=1
        gpgkey=https://packages.wazuh.com/key/GPG-KEY-WAZUH
        enabled=1
        name=RHEL-$releasever - Wazuh
        baseurl=https://packages.wazuh.com/yum/rhel/$releasever/$basearch
        protect=1
        EOF
        yum install wazuh-agent
        exit

### Установка на Fedora
        sudo su
        cat > /etc/yum.repos.d/wazuh.repo <<\EOF
        [wazuh_repo]
        gpgcheck=1
        gpgkey=https://packages.wazuh.com/key/GPG-KEY-WAZUH
        name=Fedora-$releasever - Wazuh
        enabled=1
        baseurl=https://packages.wazuh.com/yum/fc/$releasever/$basearch
        protect=1
        EOF
        yum install wazuh-agent
        exit

### Установка на Amazon Linux
        sudo su
        cat > /etc/yum.repos.d/wazuh.repo <<\EOF
        [wazuh_repo]
        gpgcheck=1
        gpgkey=https://packages.wazuh.com/key/GPG-KEY-WAZUH
        name=Amazon Linux - Wazuh
        enabled=1
        baseurl=https://packages.wazuh.com/yum/el/7/$basearch
        protect=1
        EOF
        yum install wazuh-agent
        exit

### Установка на Mac OC X
Загрузите пакет вручную из [Wazuh Packages List](https://documentation.wazuh.com/current/installation-guide/packages-list/index.html)  
Установите его командой

        installer -pkg wazuh-agent-2.0-2.pkg -target /  

Или пользуя GUI.

### Установка на Solaris
Загрузите пакет вручную из [Wazuh Packages List](https://documentation.wazuh.com/current/installation-guide/packages-list/index.html)  
Установите его командой  
Для Solaris 11: `pkg install -d wazuh-agent_2.0.p5p wazuh-agent`  
Для Solaris 10: `pkgadd -d wazuh-agent_2.0.pkg`  

### Регистрация агента для Linux через Wazuh API
Используйте этот способ только для хостов, имеющих фиксированные IP адреса. Как правило это серверы. Дело в том, что API выдает индивидуальный ключ, привязывая его к IP адресу, если ваш хост получает адрес автоматически  от сервиса DHCP и этот адрес не фмксирован специально на DHCP-сервере, адрес хоста может измениться, и тогда агент не сможет установить соединение с сервером. При ручной регистрации, описанной в следующем разделе, вы можете указать серверу, что агент имеет динамический адрес.  
Скопируйте скрипт регистрации агента через Wazuh API командой:  

        wget https://raw.githubusercontent.com/wazuh/wazuh-api/2.0/examples/api-register-agent.sh  

Отредактируйте его, установив правильные параметры соединения с Wazuh API, они в самом начале скрипта, обратите внимание на значение переменной `PROTOCOL` оно должно соответствовать конфигурации Wazuh API, выбранной вами при установке Wazuh Addon:  

        #!/bin/bash

        ###
        #  Shell script for registering agents automatically with the API
        #  Copyright (C) 2017 Wazuh, Inc. All rights reserved.
        #  Wazuh.com
        #
        #  This program is a free software; you can redistribute it
        #  and/or modify it under the terms of the GNU General Public
        #  License (version 2) as published by the FSF - Free Software
        #  Foundation.
        ###


        # Connection variables
        API_IP="10.0.0.1"
        API_PORT="55000"
        PROTOCOL="http"
        USER="foo"
        PASSWORD="bar"

Теперь можно запускать скрипт на хосте (от имени суперюзера).

### Ручная регистрация агента
Находясь на консоли, хоста откройте дополнительный SSH-терминал к серверу LittleBeat от имени пользователя little  
В Главном меню выбирите "выход в shell"  
Выполните команду: `/var/ossec/bin/manage_agents`  
Увидите вот такое меню:  

        ****************************************
        * Wazuh v2.0 Agent manager.            *
        * The following options are available: *
        ****************************************
           (A)dd an agent (A).
           (E)xtract key for an agent (E).
           (L)ist already added agents (L).
           (R)emove an agent (R).
           (Q)uit.
        Choose your action: A,E,L,R or Q: 

Выбирите команду меню `A` (Add Agent)  
Введите имя нового агента (лучше использовать имя хоста)  
Введите IP адрес нового агента, если он выделяется динамически можно ввести CIDR, например, 192.168.22.0/24, или написать `any` для произвольного адреса.  
В следующей строке вы можете ввести ID нового агента, если вам не нравится предложенный по умолчанию и указанный в квадратных скобках вот так `* An ID for the new agent[002]: `. Если просто нажмете enter останется ID по умолчанию. Запомните его.  
На вопрос `Confirm adding it?(y/n): ` отвечайте `y` если всё правильно. Вы вернетесь в меню управления агентами.  
Теперь вам необходимо вывести на консоль ключ агента. Выбирайте пункт `E` Увидите что-то подобное:  

        Available agents: 
           ID: 001, Name: eugene-Aspire-E5-521, IP: 192.168.122.1
           ID: 002, Name: pupkin, IP: any
        Provide the ID of the agent to extract the key (or '\q' to quit): 

Укажите ID нужного агента. И увидите:  

        Agent key information for '002' is:        
     
   MDAyIHB1cGtpbiBhbnkgNjMwOTZlZGIxOTNiOWRlYjU0NDllMzA5OTNhYmQ3ZTM2ZDUzNTE1YTI0OGMwZDhjNzc3NjljZDkyMDIzODc4Mw==

        ** Press ENTER to return to the main menu.

Скопируйте эту строчку с абракадаброй (base64 encoded string) в буфер обмена

На консоли хоста также запустите от имени суперпользователя команду `/var/ossec/bin/manage_agents`  
Вы увидите несколько другое меню:  

        ****************************************
        * Wazuh v2.0 Agent manager.            *
        * The following options are available: *
        ****************************************
           (I)mport key from the server (I).
           (Q)uit.
        Choose your action: I or Q:

Выбор здесь небольшой. Выбираем `I`. Получаем приглашение  

        * Provide the Key generated by the server.
        * The best approach is to cut and paste it.
        *** OBS: Do not include spaces or new lines.

        Paste it here (or '\q' to quit): 

Вставляем ключ из буфера обмена и нажимаем enter.  
Выходим из меню опцией `Q` и вводим команду от суперпользователя `/var/ossec/bin/ossec-control restart`

Не забудьте закрыть консоль на сервере LittleBeat.  

На Mac OS X путь к утилитам агента немного другой. Вместо `/var/ossec/` `/Library/Ossec/`. Соответственно команды будут: `/Library/Ossec/bin/manage_agents` и `/Library/Ossec/bin/ossec-control restart`. На Windows после установки появляется графическая оболочка `ossec-manager` в меню программ.  

[Home](Home)  
[Wazuh HostIDS Addon](Wazuh-HostIDS-Addon)  
[OSSEC агент на русской Windows](OSSEC-агент-на-русской-Windows)  
[Пополнение данных Wazuh](Пополнение-данных-Wazuh)
[Зачем нужен Wazuh](Зачем-нужен-Wazuh)  
[Использование OpenSCAP](Использование-OpenSCAP)  


