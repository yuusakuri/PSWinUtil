---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUStartupEntry
---

# Get-WUStartupEntry

## SYNOPSIS

Gets Windows startup entries.

## SYNTAX

### __AllParameterSets

```
Get-WUStartupEntry [[-Name] <string>] [[-Scope] <string[]>] [<CommonParameters>]
```

## DESCRIPTION

Gets startup command lines from one or more current user and local machine Run registry keys. Command lines are returned exactly as stored and are not parsed.

## EXAMPLES

### Example 1

```powershell
Get-WUStartupEntry -Name 'ExampleApp' -Scope User
```

Gets the current user startup entry named ExampleApp.

### Example 2

```powershell
Get-WUStartupEntry -Name 'ExampleApp' -Scope User, Machine
```

Gets ExampleApp from the current user and local machine startup entries.

## PARAMETERS

### -Name

Specifies the startup entry name. When omitted, all named entries in the selected scope are returned.

```yaml
Type: System.String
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

### -Scope

Specifies one or more of All, User, and Machine. All selects User and Machine. The default value is All.

```yaml
Type: System.String[]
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

### None

## OUTPUTS

### PSWinUtil.StartupEntry

## NOTES

## RELATED LINKS
