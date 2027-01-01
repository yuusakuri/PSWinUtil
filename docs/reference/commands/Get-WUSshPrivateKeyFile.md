---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUSshPrivateKeyFile
---

# Get-WUSshPrivateKeyFile

## SYNOPSIS

Lists files with a supported private SSH key header.

## SYNTAX

### __AllParameterSets

```
Get-WUSshPrivateKeyFile [[-LiteralPath] <string>] [<CommonParameters>]
```

## DESCRIPTION

Lists files with a supported private SSH key header.

## EXAMPLES

### Example 1

```powershell
Get-WUSshPrivateKeyFile
```

Lists files with a supported private SSH key header.

## PARAMETERS

### -LiteralPath

Specifies a file system path without wildcard expansion.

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

### System.IO.FileInfo

## NOTES

## RELATED LINKS
