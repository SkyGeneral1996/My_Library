# 12. Источники и словарь

[Оглавление](README.md)

Официальные страницы проверялись 8 декабря 2026 года. Разделы `latest` и Microsoft Learn обновляются; при внедрении сверяйте их с установленной версией. Текст пособия содержит рекомендуемый проект и процедуры проверки, а не сертифицированную конфигурацию конкретного учреждения.

## Windows и управление

- [Требования AppLocker](https://learn.microsoft.com/en-us/windows/security/application-security/application-control/windows-defender-application-control/applocker/requirements-to-use-applocker) — поддержка применения политик.
- [Доступность App Control и AppLocker](https://learn.microsoft.com/en-us/windows/security/application-security/application-control/windows-defender-application-control/feature-availability) — версии и функциональность.
- [Обзор App Control и AppLocker](https://learn.microsoft.com/en-us/windows/security/application-security/application-control/windows-defender-application-control/wdac-and-applocker-overview) — различия подходов.
- [Администрирование AppLocker](https://learn.microsoft.com/en-us/windows/security/application-security/application-control/app-control-for-business/applocker/administer-applocker) — коллекции и правила.
- [Правила пути AppLocker](https://learn.microsoft.com/en-us/windows/security/application-security/application-control/windows-defender-application-control/applocker/understanding-the-path-rule-condition-in-applocker) — риск записываемых каталогов.
- [MLGPO и локальный редактор](https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-server-2012-R2-and-2012/dn789197%28v%3Dws.11%29) — концепция отдельных локальных объектов; страница предыдущих версий, интерфейс проверяется на Windows 11.
- [Security Compliance Toolkit](https://learn.microsoft.com/windows/security/threat-protection/windows-security-configuration-framework/security-compliance-toolkit-10) — инструменты анализа и переноса политик.
- [DisableCMD](https://learn.microsoft.com/en-us/windows/client-management/mdm/policy-csp-admx-shellcommandpromptregedittools) — описание политики командной строки.
- [Settings policies](https://learn.microsoft.com/en-us/windows/client-management/mdm/policy-csp-settings) — видимость и ограничения настроек.
- [Обработка GPO](https://learn.microsoft.com/en-us/windows-server/identity/ad-ds/manage/group-policy/group-policy-processing) — наследование и loopback.
- [Windows LAPS](https://learn.microsoft.com/en-us/windows-server/identity/laps/laps-overview) — управление локальными админпаролями.
- [Assigned Access](https://learn.microsoft.com/en-us/windows/configuration/assigned-access/) — киоск и ограниченный пользовательский интерфейс.
- [Поддерживаемые версии Windows](https://learn.microsoft.com/en-us/windows/release-health/supported-versions-windows-client) — сроки и редакции.

## Питание и удалённые команды

- [WoL и завершение Windows](https://learn.microsoft.com/en-us/troubleshoot/windows-client/deployment/wake-on-lan-feature).
- [Состояния питания](https://learn.microsoft.com/en-us/windows/win32/power/system-power-states).
- [shutdown](https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/shutdown).
- [Безопасность PowerShell Remoting](https://learn.microsoft.com/en-us/powershell/scripting/learn/remoting/winrmsecurity).
- [Второй переход](https://learn.microsoft.com/en-us/powershell/scripting/security/remoting/ps-remoting-second-hop).
- [JEA](https://learn.microsoft.com/en-us/powershell/scripting/security/remoting/jea/overview).
- [OpenSSH для Windows](https://learn.microsoft.com/en-us/windows-server/administration/OpenSSH/openssh-overview).
- [Intel vPro / AMT: возможности управления](https://www.intel.com/content/dam/www/public/us/en/documents/solution-briefs/vpro-platform-management-for-a-smart-connected-world.pdf) — общий обзор, поддержка проверяется по конкретной модели.

## Восстановление

- [Sysprep generalize](https://learn.microsoft.com/en-us/windows-hardware/manufacture/desktop/sysprep--generalize--a-windows-installation?view=windows-11).
- [Параметры Sysprep](https://learn.microsoft.com/en-us/windows-hardware/manufacture/desktop/sysprep-command-line-options?view=windows-11).
- [UWF](https://learn.microsoft.com/en-us/windows/configuration/unified-write-filter/).
- [Обслуживание UWF](https://learn.microsoft.com/en-us/windows/configuration/unified-write-filter/service-uwf-protected-devices).
- [FOG Project](https://docs.fogproject.org/en/latest/).
- [Deep Freeze Enterprise](https://www.faronics.com/products/deep-freeze/enterprise).

## Класс и дополнительные платформы

- [Veyon: функции](https://docs.veyon.io/en/latest/user/features.html).
- [Veyon: настройка и аутентификация](https://docs.veyon.io/en/latest/admin/configuration.html).
- [Veyon: правила доступа](https://docs.veyon.io/en/latest/admin/access-control-rules.html).
- [Veyon: справочник конфигурации](https://docs.veyon.io/en/latest/admin/reference.html).
- [Veyon: CLI](https://docs.veyon.io/en/latest/admin/cli.html).
- [MeshCentral](https://docs.meshcentral.com/).
- [GLPI](https://www.glpi-project.org/en/).
- [NetSupport School](https://www.netsupportschool.com/).
- [Autopilot](https://learn.microsoft.com/en-us/autopilot/).

## Словарь

| Термин | Значение |
|---|---|
| AD DS | Доменная служба каталогов Windows Server |
| GPO | Объект групповой политики |
| MLGPO | Несколько локальных объектов политики для разных пользовательских областей |
| OU | Организационная единица AD, контейнер для организации и политик |
| ACL | Список правил доступа к объекту/ресурсу |
| VLAN | Логически отдельный сетевой сегмент на коммутаторах |
| WoL | Пробуждение через сеть при поддержке аппаратуры |
| Magic Packet | Пакет с повторённым MAC для WoL |
| S5 | Мягкое выключение; не полное снятие питания |
| Fast Startup | Гибридное завершение, влияющее на сценарии питания |
| UWF / overlay | Фильтр записи / слой перенаправленных изменений |
| Audit / enforcement | Наблюдение за предполагаемыми блокировками / фактическое применение |
| Allowlist | Набор разрешённых приложений/действий |
| MDM | Управление устройствами через соответствующую платформу |
| LAPS | Управление уникальными локальными админпаролями |
| PXE | Сетевая загрузка для подготовленных сценариев |
| VM | Виртуальная машина |

## Что остаётся проверить в кабинете

Редакции и сборки Windows, модель свича, доступ к DHCP, количество мест, модель NIC/UEFI, действующие лицензии, список курсов и ПО, путь сохранения работ, наличие ответственного администратора. Эти неизвестные не скрыты за готовыми адресами и универсальными политиками.
