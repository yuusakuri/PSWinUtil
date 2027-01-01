---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUChromeProfileEmail
---

# Get-WUChromeProfileEmail

## SYNOPSIS

Gets the recorded email address from a Chrome profile.

## SYNTAX

### __AllParameterSets

```
Get-WUChromeProfileEmail [-ProfilePath] <string> [<CommonParameters>]
```

## DESCRIPTION

Gets the recorded email address from a Chrome profile.

## EXAMPLES

### Example 1

```powershell
Get-WUChromeProfileEmail -ProfilePath 'C:\Chrome\Default'
```

Gets the recorded email address from a Chrome profile.

## PARAMETERS

### -ProfilePath

Specifies the Chrome profile directory.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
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
