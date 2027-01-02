---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Add-WUPathEnvironmentVariable
---

# Add-WUPathEnvironmentVariable

## SYNOPSIS

Adds paths to the PATH environment variable.

## SYNTAX

### __AllParameterSets

```
Add-WUPathEnvironmentVariable [-Path] <string[]> [-Scope <string[]>] [-Prepend] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION

Adds paths to one or more Process, User, or Machine PATH values. Empty PATH items are removed when the value is read. Existing item text and order are preserved. Duplicate checks use Compare-WUPath to expand references in the selected scope, trim whitespace, normalize separators and fully resolved absolute paths, preserve roots, and ignore case and non-root trailing separators.

## EXAMPLES

### Example 1

```powershell
Add-WUPathEnvironmentVariable -Path 'C:\Tools', 'C:\Apps\bin' -Scope User
```

Adds two paths to the end of the current user PATH.

### Example 2

```powershell
Add-WUPathEnvironmentVariable -Path 'C:\Required\bin' -Scope Process -Prepend
```

Adds a path to the start of the current process PATH.

### Example 3

```powershell
Add-WUPathEnvironmentVariable -Path 'C:\Tools' -Scope Process, User
```

Adds C:\Tools to the current process and current user PATH values.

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

### -Path

Specifies one or more paths to add. The paths do not need to exist.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -Prepend

Adds the new paths before the existing PATH items. By default, new paths are added after existing items.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -Scope

Specifies one or more of Process, User, and Machine. The default value is Process.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### System.String

## OUTPUTS

### None

## NOTES

## RELATED LINKS
