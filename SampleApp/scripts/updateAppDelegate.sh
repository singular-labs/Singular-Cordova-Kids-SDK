#!/bin/bash
# cordova-ios 8 generates a Swift AppDelegate and SceneDelegate under platforms/ios/App.
# Replace them with the sample's versions, which forward launch options and links to the plugin.
if [ -d platforms/ios/App ]; then
  cp AppDelegate.swift SceneDelegate.swift platforms/ios/App/
fi
