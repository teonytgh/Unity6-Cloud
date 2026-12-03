FROM ubuntu:24.04

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates \
    && sed -i 's@http://@https://@g' /etc/apt/sources.list.d/ubuntu.sources \
    && apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
      curl dbus-x11 fonts-dejavu-core git gnome-keyring gnupg libasound2t64 libgl1-mesa-dri \
      desktop-file-utils libglu1-mesa libsecret-tools libvulkan1 mesa-utils mesa-vulkan-drivers novnc openbox unzip websockify x11vnc xvfb xauth \
    && curl -fsSL https://hub.unity3d.com/linux/keys/public -o /tmp/unityhub.asc \
    && gpg --batch --dearmor -o /usr/share/keyrings/unityhub.gpg /tmp/unityhub.asc \
    && rm /tmp/unityhub.asc \
    && echo 'deb [arch=amd64 signed-by=/usr/share/keyrings/unityhub.gpg] https://hub.unity3d.com/linux/repos/deb stable main' > /etc/apt/sources.list.d/unityhub.list \
    && curl -fsSL https://packages.mozilla.org/apt/repo-signing-key.gpg -o /usr/share/keyrings/mozilla.asc \
    && test "$(gpg --show-keys --with-colons /usr/share/keyrings/mozilla.asc | awk -F: '$1=="fpr"{print $10;exit}')" = 35BAA0B33E9EB396F59CA838C0BA5CE6DC6315A3 \
    && echo 'deb [signed-by=/usr/share/keyrings/mozilla.asc] https://packages.mozilla.org/apt mozilla main' > /etc/apt/sources.list.d/mozilla.list \
    && printf 'Package: firefox\nPin: origin packages.mozilla.org\nPin-Priority: 1000\n' > /etc/apt/preferences.d/mozilla \
    && apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends unityhub firefox \
    && if id ubuntu >/dev/null 2>&1; then userdel --remove ubuntu; fi \
    && useradd --create-home --uid 1000 --shell /bin/bash vscode \
    && apt-get clean \
    && find /var/lib/apt/lists -maxdepth 1 -type f -delete
