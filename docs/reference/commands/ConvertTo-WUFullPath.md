---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: ConvertTo-WUFullPath
---

# ConvertTo-WUFullPath

## SYNOPSIS

Converts file system paths to fully qualified paths.

## SYNTAX

### __AllParameterSets

```
ConvertTo-WUFullPath [-Path] <string[]> [<CommonParameters>]
```

## DESCRIPTION

Converts relative or fully qualified file system paths without checking whether they exist. Paths from other PowerShell providers are rejected.

## EXAMPLES

### Example 1

```powershell
ConvertTo-WUFullPath -Path '.\logs\app.log'
```

Returns the fully qualified file system path without requiring the file to exist.

### Example 2

```powershell
ConvertTo-WUFullPath -Path 'Env:\Path'
```

Reports an error because the Environment provider is not a file system provider.

## PARAMETERS

### -Path

Specifies one or more file system paths to convert.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- FullName
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: true
  ValueFromPipelineByPropertyName: true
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

### System.String

## OUTPUTS

### System.String

## NOTES

## RELATED LINKS
