---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUAndroidEmulatorPort
---

# Get-WUAndroidEmulatorPort

## SYNOPSIS

Gets available Android emulator console ports.

## SYNTAX

### __AllParameterSets

```
Get-WUAndroidEmulatorPort [[-Count] <int>] [<CommonParameters>]
```

## DESCRIPTION

Requires adb.exe on PATH. Returns the requested number of distinct even console ports from 5554 through 5682 in ascending order. A port is unavailable when adb reports its emulator serial or when its console or adjacent adb TCP port cannot be bound exclusively on the IPv4 or IPv6 loopback address. Throws when fewer ports are available than requested.

## EXAMPLES

### Example 1

```powershell
$port = Get-WUAndroidEmulatorPort
Start-WUAndroidEmulator -Name 'Example_API_35' -Port $port
```

Starts Example_API_35 on the first available emulator console port.

### Example 2

```powershell
Get-WUAndroidEmulatorPort -Count 3
```

Gets three distinct available emulator console ports.

## PARAMETERS

### -Count

Specifies the number of available console ports to return, from 1 through 64. The default is 1.

```yaml
Type: System.Int32
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

### None

## OUTPUTS

### System.Int32

## NOTES

## RELATED LINKS
