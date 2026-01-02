[app]
title = Hazmat Driver
package.name = hazmatdriver
package.domain = org.hazmat
source.dir = .
source.include_exts = py,png,jpg,kv,json
version = 0.1
orientation = portrait
fullscreen = 0
log_level = 2

requirements = python3,kivy,requests,numpy,plyer,geopy,pyzbar,kivy_garden.mapview,opencv-python-headless,idna,h11,anyio,sniffio,typing-extensions,annotated-types,pyjnius>=1.6.1

android.api = 31
android.minapi = 24
android.archs = arm64-v8a,armeabi-v7a
android.permissions = INTERNET,ACCESS_FINE_LOCATION,ACCESS_COARSE_LOCATION,CAMERA

[buildozer]
log_level = 2
requirements_source = pip

