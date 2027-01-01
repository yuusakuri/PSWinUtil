---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Test-WUAndroidEmulatorPort
---

# Test-WUAndroidEmulatorPort

## SYNOPSIS

Tests whether Android emulator console ports are available.

## SYNTAX

### __AllParameterSets

```
Test-WUAndroidEmulatorPort [-Port] <int[]> [<CommonParameters>]
```

## DESCRIPTION

Requires adb.exe on PATH. Returns one Boolean for each specified console port in input order. A port is unavailable when adb reports its emulator serial or when its console or adjacent adb TCP port cannot be bound exclusively on the IPv4 or IPv6 loopback address.

## EXAMPLES

### Example 1

```powershell
Test-WUAndroidEmulatorPort -Port 5554
```

Returns whether console port 5554 is available.

### Example 2

```powershell
5554, 5556, 5558 | Test-WUAndroidEmulatorPort
```

Returns one Boolean value for each specified console port.

## PARAMETERS

### -Port

Specifies one or more even Android emulator console ports from 5554 through 5682. Accepts pipeline input.

```yaml
Type: System.Int32[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: true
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

### System.Int32

## OUTPUTS

### System.Boolean

## NOTES

## RELATED LINKS
