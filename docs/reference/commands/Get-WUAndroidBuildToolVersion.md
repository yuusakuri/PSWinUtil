---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUAndroidBuildToolVersion
---

# Get-WUAndroidBuildToolVersion

## SYNOPSIS

Lists stable Android SDK Build Tools versions.

## SYNTAX

### __AllParameterSets

```
Get-WUAndroidBuildToolVersion [-Latest] [<CommonParameters>]
```

## DESCRIPTION

Lists stable Android SDK Build Tools versions.

## EXAMPLES

### Example 1

```powershell
Get-WUAndroidBuildToolVersion
```

Lists stable Android SDK Build Tools versions.

## PARAMETERS

### -Latest

Selects the latest available stable version or the current commit, depending on the command.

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

## OUTPUTS

### System.String

## NOTES

## RELATED LINKS
