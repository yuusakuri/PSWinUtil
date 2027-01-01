---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Set-WUJapaneseKeyboardLayout
---

# Set-WUJapaneseKeyboardLayout

## SYNOPSIS

Sets the physical layout used with the Japanese Microsoft IME.

## SYNTAX

### __AllParameterSets

```
Set-WUJapaneseKeyboardLayout [-Layout] <string> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

Replaces the current user language list with Japanese, configures the Japanese preload entry, and sets the Japanese keyboard layout and keyboard driver registry values for a US or Japanese physical keyboard. The command does not restart Windows. A restart is required. Physical key behavior, Microsoft IME input, and restoration still require verification on supported Windows 11 Home and Pro devices.

## EXAMPLES

### Example 1

```powershell
Set-WUJapaneseKeyboardLayout -Layout US
```

Configures the Japanese Microsoft IME for a US physical keyboard.

### Example 2

```powershell
Set-WUJapaneseKeyboardLayout -Layout Japanese
```

Configures the Japanese Microsoft IME for a Japanese physical keyboard.

## PARAMETERS

### -Confirm

Prompts you for confirmation before running the cmdlet.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cf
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

### -Layout

Specifies US or Japanese.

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

### -WhatIf

Shows what would happen if the cmdlet runs. The cmdlet is not run.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- wi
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

### None

## OUTPUTS

### PSWinUtil.JapaneseKeyboardLayout

## NOTES

## RELATED LINKS
