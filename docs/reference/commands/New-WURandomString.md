---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: New-WURandomString
---

# New-WURandomString

## SYNOPSIS

Creates a cryptographically random string.

## SYNTAX

### __AllParameterSets

```
New-WURandomString [-Length] <int> [<CommonParameters>]
```

## DESCRIPTION

Creates a string from uppercase letters, lowercase letters, and digits. RandomNumberGenerator is used with rejection sampling to avoid selection bias.

## EXAMPLES

### Example 1

```powershell
New-WURandomString -Length 32
```

Returns a 32-character string containing only letters and digits.

### Example 2

```powershell
New-WURandomString -Length 0
```

Reports a parameter validation error because Length must be at least one.

## PARAMETERS

### -Length

Specifies the number of characters to create.

```yaml
Type: System.Int32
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
