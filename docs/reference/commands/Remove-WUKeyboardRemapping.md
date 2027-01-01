---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Remove-WUKeyboardRemapping
---

# Remove-WUKeyboardRemapping

## SYNOPSIS

Removes Windows keyboard scan code mappings.

## SYNTAX

### BySource (Default)

```
Remove-WUKeyboardRemapping -SourceScanCode <ushort> [-WhatIf] [-Confirm] [<CommonParameters>]
```

### All

```
Remove-WUKeyboardRemapping -All [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

Removes one source scan code mapping or the complete Scancode Map registry value. Other valid mappings are preserved. Windows must be restarted before the change affects keyboard input. The command does not start an elevated process.

## EXAMPLES

### Example 1

```powershell
Remove-WUKeyboardRemapping -SourceScanCode 58
```

Removes the mapping for the Caps Lock scan code.

### Example 2

```powershell
Remove-WUKeyboardRemapping -All
```

Removes all keyboard scan code mappings.

## PARAMETERS

### -All

Removes the complete Scancode Map registry value.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: All
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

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

### -SourceScanCode

Specifies the source scan code mapping to remove.

```yaml
Type: System.UInt16
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: BySource
  Position: Named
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

### None

## NOTES

## RELATED LINKS
