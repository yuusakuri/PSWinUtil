---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUUnusedPort
---

# Get-WUUnusedPort

## SYNOPSIS

Gets a locally available TCP port.

## SYNTAX

### __AllParameterSets

```
Get-WUUnusedPort [[-AddressFamily] <string>] [<CommonParameters>]
```

## DESCRIPTION

Gets a locally available TCP port.

## EXAMPLES

### Example 1

```powershell
Get-WUUnusedPort
```

Gets a locally available TCP port.

## PARAMETERS

### -AddressFamily

Selects the IPv4 or IPv6 address family.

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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

### System.Int32

## NOTES

## RELATED LINKS
