---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Invoke-WUGitDiffUncommittedFiles
---

# Invoke-WUGitDiffUncommittedFiles

## SYNOPSIS

Lists changed Git paths for uncommitted tracked changes.

## SYNTAX

### __AllParameterSets

```
Invoke-WUGitDiffUncommittedFiles [[-Path] <string>] [<CommonParameters>]
```

## DESCRIPTION

Lists changed Git paths for uncommitted tracked changes.

## EXAMPLES

### Example 1

```powershell
Invoke-WUGitDiffUncommittedFiles
```

Lists changed Git paths for uncommitted tracked changes.

## PARAMETERS

### -Path

Specifies the working directory.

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

### System.String

## NOTES

## RELATED LINKS
