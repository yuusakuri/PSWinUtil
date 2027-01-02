---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUPublicIPAddress
---

# Get-WUPublicIPAddress

## SYNOPSIS

Gets the public IP address seen by the selected internet endpoint.

## SYNTAX

### __AllParameterSets

```
Get-WUPublicIPAddress [[-AddressFamily] <string>] [<CommonParameters>]
```

## DESCRIPTION

Gets the public IP address seen by the selected internet endpoint.

## EXAMPLES

### Example 1

```powershell
Get-WUPublicIPAddress
```

Gets the public IP address seen by the selected internet endpoint.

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

### System.Net.IPAddress

## NOTES

## RELATED LINKS
