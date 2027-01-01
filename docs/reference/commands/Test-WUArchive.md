---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Test-WUArchive
---

# Test-WUArchive

## SYNOPSIS

Tests the integrity of an archive file.

## SYNTAX

### __AllParameterSets

```
Test-WUArchive [-LiteralPath] <string> [<CommonParameters>]
```

## DESCRIPTION

Tests the integrity of an archive file.

## EXAMPLES

### Example 1

```powershell
Test-WUArchive -LiteralPath '.\backup.zip'
```

Tests the integrity of an archive file.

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

### System.Boolean

## NOTES

## RELATED LINKS
