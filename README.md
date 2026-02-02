# Demo orchestrating JavaFX RPA task

## Resources
- Operaton+Robot Framework playground: https://datakurre.github.io/operaton-robot-playground/index.html
- Purjo as generic worker: https://github.com/datakurre/purjo

## Challenges

### Accessing SUA

Accessibility of the SUA depends highly on the desktop environment. Wayland lacks certain interfaces, X11 sessions and Windows work rather well. 

#### Mitigation

##### PlatynUI

Run on Linux X11 or Windows, using PlatynUI: https://github.com/imbus/robotframework-PlatynUI

Requirements: 
- .Net 8 runtime

With `PlatynUI.Spy` we can extract locators from the the application. 

##### Alternative to PlatynUI

There is `robotframework-javaui` that uses javaagent to access the SUA. However, the library is in early stage and requires agent-instrumentation activated in the application: https://github.com/manykarim/robotframework-javaui

# Glossary

**RF** : Robot Framework
**SUA** : System Under Automation
