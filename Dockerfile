FROM netboxcommunity/netbox:v4.5-4.0.2

USER root

# 1. Оновлюємо репозиторії та ставимо curl
# 2. Завантажуємо скрипт get-pip і встановлюємо pip прямо у venv NetBox
# 3. Встановлюємо наш плагін
RUN apt-get update && apt-get install -y curl && \
    curl -sS https://bootstrap.pypa.io/get-pip.py | /opt/netbox/venv/bin/python3 && \
    /opt/netbox/venv/bin/python3 -m pip install --no-cache-dir netbox-floorplan-plugin

USER netbox
