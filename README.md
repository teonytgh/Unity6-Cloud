# Unity6-Cloud

Среда для Unity 6.3 LTS и Android в GitHub Codespaces.

## Первый запуск с Android

1. В GitHub создайте репозиторий `Unity6-Cloud` с начальным README. В разделе Billing проверьте остаток квоты для Codespaces и Actions. Если к аккаунту уже привязан способ оплаты, проверьте, что для обоих продуктов платный перерасход заблокирован. Используйте личный аккаунт для оплаты Codespace бесплатной квотой.
2. Создайте один Codespace на машине с 2 ядрами и 32 ГБ диска. В браузерном VS Code загрузите архив в корень через Explorer → Upload. Выполните в терминале:

   ```bash
   unzip -o Unity6-Cloud.zip
   rm -- Unity6-Cloud.zip
   git add .devcontainer .github Assets Packages ProjectSettings .gitignore README.md
   git commit -m "Configure Unity 6 Android development"
   git push
   ```

   Выполните команду **Codespaces: Rebuild Container** через палитру VS Code. После перестроения вернитесь в терминал.

3. Запустите `./.devcontainer/desktop.sh` и задайте отдельный пароль VNC. Откройте панель **Ports** и проверьте, что порт **6080** имеет видимость **Private**, а адрес начинается с `https://`. Если порт отсутствует, добавьте только 6080. Откройте напечатанную скриптом ссылку в браузере, где вы вошли в GitHub. Подключитесь и введите пароль VNC. Порт 5900 доступен только внутри контейнера.
4. В Unity Hub внутри рабочего стола выберите **Sign in**. Войдите в Unity ID в Firefox внутри этого же рабочего стола, чтобы ответ браузера вернулся в Hub. В **Licenses** проверьте Unity Personal. При необходимости выберите **Add license → Get a free personal license**.
5. Во втором терминале выполните `./.devcontainer/install-editor.sh` для установки закреплённой версии Unity 6.3 LTS и Android Build Support с SDK, NDK и OpenJDK. Откройте корень проекта в Hub, в Unity выберите **Cloud Smoke → Build Android APK**. Эта команда сохранит сцену и соберёт подписанный отладочным ключом APK в `Build/Android/Unity6Cloud.apk`. В Explorer можно скачать APK на телефон.
6. После работы сохраните изменения в Git и остановите Codespace из списка на github.com/codespaces. Остановленная машина всё ещё расходует квоту хранения. Если окружение не нужно, удалите Codespace после сохранения файлов и возврата лицензии через выход из Unity Hub.

## GitHub Actions

Проект содержит вручную запускаемый workflow **Unity Android APK**. Задание пропускается, пока переменная репозитория `ENABLE_GAMECI` не равна `true`. GameCI документирует активацию Personal с `UNITY_LICENSE`, `UNITY_EMAIL` и `UNITY_PASSWORD` в GitHub Actions Secrets. Этот путь оставлен как опциональный. Сборка непосредственно в лицензированном редакторе Codespace доступна без CI-секретов.

Workflow рассчитан на стандартный Linux runner, ограничен 45 минутами и хранит APK один день. Перед включением проверьте квоты и настройки биллинга. Условия Unity Personal и доступность активации определяет Unity.

- [Квоты GitHub Codespaces](https://docs.github.com/en/billing/concepts/product-billing/github-codespaces)
- [Доступ к портам Codespaces](https://docs.github.com/en/codespaces/developing-in-a-codespace/forwarding-ports-in-your-codespace)
- [Unity Hub на Linux](https://docs.unity.com/en-us/hub/install-hub-linux)
- [Лицензии Unity Hub](https://docs.unity.com/en-us/hub/manage-license)
- [Активация GameCI](https://game.ci/docs/github/activation/)
