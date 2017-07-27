Wazuh агент для Windows отличается одной нехорошестью. Он присылает серверу лог на русском языке в кодировке utf8, который стандартны декодер Wazuh обработать не может. Но из этой ситуации есть очень простой выход. Достаточно использовать "родной" OSSEC-agent. Он шлет сообщения на английском, сохраняя данные на русском языке в кодировке cp1251. Под данными я имею ввиду значения полей, например, имя пользователя. Это правильное решение. И декодер нормально работает и русским языком можно пользоваться. Но небольшая модификация настроек LittleBeat нужна. Необходимо поправить файл `/etc/logstash/conf.d/02-wazuh.conf` в секции `input` надо указать кодировку источника. Оригинальная секция выглядит вот так:

	input {
	   file {
	       type => "wazuh-alerts"
	       path => "/var/ossec/logs/alerts/alerts.json"
	       codec => "json"
	   }
	}

А надо вот так:

	input {
	   file {
	       type => "wazuh-alerts"
	       path => "/var/ossec/logs/alerts/alerts.json"
	       codec => json {charset => "Windows-1251"}
	   }
	}

Теперь надо рестартовать Logstash. Это можно сделать из главного меню SSH-консоли LittleBeat.

Для установки агента OSSEC на Windows, воспользуйтесь этой ссылкой: [https://ossec.github.io/downloads.html](https://ossec.github.io/downloads.html). Последняя версия агента вполне годится. Wazuh-server при этом никак править не надо.

### Регистрация агента на сервере с использованием Wazuh API

Вы можете использовать [PowerShell скрипт](https://raw.githubusercontent.com/wazuh/wazuh-api/2.0/examples/api-register-agent.ps1) для автоматизации регистрации нового агента на сервере LittleBeat, только сначала необходимо указать в секции `# Configuration` этого скрипта ваши параметры соединения с Wazuh API. Обратите внимание на протокол соединения (http/https) он должен соответствовать вашим настройкам, выбранным при установке Wazuh Addon. 

	# Configuration
	$base_url = "http://<Wazuh-Manager-IP>:55000"
	$username = "foo"
	$password = "bar"
	$agent_name = $env:computername
	$path = "C:\Program Files (x86)\ossec-agent\"
	$config = "C:\Program Files (x86)\ossec-agent\ossec.conf"
	$wazuh_manager = "<Wazuh-Manager-IP>"

Параметры `$agent_name`, `$path`, `$config` изменять не следует. Этот скрипт должен запускаться с полномочиями администратора локальной системы.

### Ручная регистрация агента

Выполняется абсолютно аналогично описанию представленному в статье [Установка агентов Wazuh](Установка-агентов-Wazuh), с той лишь разницей, что на Windows есть GUI-приложение `Manage Agent` которое вы можете найти в стандартном меню "Пуск".

[Home](home)  
[Wazuh HostIDS Addon](Wazuh-HostIDS-Addon)  
[Зачем нужен Wazuh](Зачем-нужен-Wazuh)  
[Установка агентов Wazuh](Установка-агентов-Wazuh)  

