# 8bitdo-monitor

This repo hosts my configuration for detecting if my 8bitdo Ultimate 2 controller is docked or not.
It publishes messages to an MQTT server.
This can be useful to get the state of your controller in home assistant for example.
This only works on Linux!

## Overview

The idea is to detect the events fired by Linux when the controller is docked/undocked, and use the `mosquitto` package to publish our messages.
Then we can configure Home Assistant to react to those changes.

## How to use

Coming soon
