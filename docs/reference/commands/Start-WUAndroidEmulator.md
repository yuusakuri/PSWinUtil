---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Start-WUAndroidEmulator
---

# Start-WUAndroidEmulator

## SYNOPSIS

Starts one or more local Android virtual devices.

## SYNTAX

### __AllParameterSets

```
Start-WUAndroidEmulator [[-Name] <string[]>] [[-Port] <int>] [[-TimeoutSeconds] <int>] [-NoWait]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

Requires emulator.exe and adb.exe on PATH. Allocates distinct available ports and starts the selected virtual devices. When Name is omitted, starts all local virtual devices. By default, waits up to TimeoutSeconds for all selected devices to become available to adb, then returns their processes.

## EXAMPLES

### Example 1

```powershell
Start-WUAndroidEmulator -Name 'Pixel_API_35'
```

Starts Pixel_API_35 on an automatically selected port and waits for it to become available to adb.

### Example 2

```powershell
Start-WUAndroidEmulator -Name 'Example_API_35' -Port 5554
```

Starts Example_API_35 with serial emulator-5554 and waits for it to become available to adb.

### Example 3

```powershell
Start-WUAndroidEmulator -Name 'Example_API_35' -NoWait
```

Starts Example_API_35 on an automatically selected port and returns immediately.

### Example 4

```powershell
Start-WUAndroidEmulator -Name 'Phone API 35', 'Tablet API 35'
```

Starts the two specified virtual devices on different automatically selected ports and waits for both to become available to adb.

### Example 5

```powershell
Start-WUAndroidEmulator
```

Starts every local Android virtual device, then waits for all devices to become available to adb.

## PARAMETERS

### -Confirm

Prompts you for confirmation before running the cmdlet.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cf
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Name

Specifies one or more Android virtual device names returned by Get-WUAndroidEmulator. Supports dynamic tab completion. When omitted, all local virtual devices are started.

```yaml
Type: System.String[]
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

### -NoWait

Returns all processes immediately after launching all selected devices.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Port

Specifies an even console port from 5554 through 5682. Requires exactly one Name. When omitted, selects available ports in ascending order. Throws before launching any process if the specified port is unavailable or too few ports are available for the selected devices.

```yaml
Type: System.Int32
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 1
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -TimeoutSeconds

Specifies the maximum wait in seconds. The default is 300.

```yaml
Type: System.Int32
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 2
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -WhatIf

Shows what would happen if the cmdlet runs. The cmdlet is not run.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- wi
ParameterSets:
- Name: (All)
  Position: Named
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

### System.Diagnostics.Process

## NOTES

## RELATED LINKS
