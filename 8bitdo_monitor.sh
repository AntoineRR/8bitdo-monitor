#!/bin/bash

# Config MQTT
MQTT_HOST="${MQTT_HOST:?set MQTT_HOST}"
MQTT_TOPIC="${MQTT_TOPIC:?set MQTT_TOPIC}"
MQTT_USER="${MQTT_USER:?set MQTT_USER}"
MQTT_PSWD="${MQTT_PSWD:?set MQTT_PSWD}"

DEVICE_SIGNATURE="0003:2DC8:310B"

MQTT_PUB="mosquitto_pub -h $MQTT_HOST -t $MQTT_TOPIC -u $MQTT_USER -P $MQTT_PSWD"

state="unknown"

udevadm monitor --udev --subsystem-match=input | while read -r line; do
    if echo "$line" | grep -q "add.*$DEVICE_SIGNATURE"; then
        if [ "$state" != "undocked" ]; then
            echo "[INFO] Manette retirée du socle → MQTT (undocked)"
            $MQTT_PUB -m "undocked"
            state="undocked"
        fi
    elif echo "$line" | grep -q "remove.*$DEVICE_SIGNATURE"; then
        if [ "$state" != "docked" ]; then
            echo "[INFO] Manette replacée sur socle → MQTT (docked)"
            $MQTT_PUB -m "docked"
            state="docked"
        fi
    fi
done
