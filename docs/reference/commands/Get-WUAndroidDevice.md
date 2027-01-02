---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUAndroidDevice
---

# Get-WUAndroidDevice

## SYNOPSIS

Gets Android hardware profile IDs that can be used to create virtual devices.

## SYNTAX

### __AllParameterSets

```
Get-WUAndroidDevice [-Connected] [-First] [<CommonParameters>]
```

## DESCRIPTION

The Get-WUAndroidDevice cmdlet gets the hardware profile IDs available to the Android SDK tools. A hardware profile describes a device configuration, such as a Pixel phone, for an AVD.

## EXAMPLES

### Example 1

```powershell
Get-WUAndroidDevice
```

Lists the available Android hardware profile IDs.

## PARAMETERS

### -Connected

Lists devices known to ADB, including their connection state.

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

### -First

Returns the first device that is ready for ADB commands.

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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

### None

## OUTPUTS

### System.String

### System.Management.Automation.PSCustomObject

## NOTES

## RELATED LINKS
