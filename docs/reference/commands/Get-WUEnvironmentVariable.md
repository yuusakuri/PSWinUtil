---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUEnvironmentVariable
---

# Get-WUEnvironmentVariable

## SYNOPSIS

Reads environment variable values from Process, User, or Machine scope.

## SYNTAX

### __AllParameterSets

```
Get-WUEnvironmentVariable [-Name] <string[]> [-Scope <string[]>] [-NoExpand] [<CommonParameters>]
```

## DESCRIPTION

Gets environment variable values from one or more Process, User, or Machine scopes. Persistent expandable values are expanded using the selected scope's Windows environment block. A missing variable produces no output.

## EXAMPLES

### Example 1

```powershell
Get-WUEnvironmentVariable -Name 'JAVA_HOME' -Scope User
```

Gets JAVA_HOME from the current user environment.

### Example 2

```powershell
Get-WUEnvironmentVariable -Name 'JAVA_HOME' -Scope Process, User
```

Gets JAVA_HOME from the current process and current user environments in the specified order.

## PARAMETERS

### -Name

Specifies one or more environment variable names.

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

### -NoExpand

Returns persistent User or Machine values without expanding environment variable references. Process values are unchanged.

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
