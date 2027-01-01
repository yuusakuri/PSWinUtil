---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Confirm-WUAction
---

# Confirm-WUAction

## SYNOPSIS

Prompts for a yes-or-no decision and returns whether the answer is yes.

## SYNTAX

### __AllParameterSets

```
Confirm-WUAction [[-Message] <string>] [[-Caption] <string>] [[-Default] <string>]
 [<CommonParameters>]
```

## DESCRIPTION

Shows the host's choice prompt, the same prompt that -Confirm uses. The console shows "[Y] Yes  [N] No  [?] Help (default is "N")", accepts Y or N in either case, asks again after any other answer, and selects the default when Enter is pressed. The default is No, so an accidental Enter does not approve the action.

The prompt fails in a session that cannot ask the user, such as one started with -NonInteractive. For a command that changes the system, prefer SupportsShouldProcess, which gives users -Confirm and -WhatIf.

## EXAMPLES

### Example 1

```powershell
if (Confirm-WUAction -Message 'Remove the cache?') { Remove-Item -LiteralPath $cache -Recurse }
```

Removes the cache only when the user answers Y.

### Example 2

```powershell
Confirm-WUAction -Message 'Open the log?' -Default Yes
```

Returns $true when the user answers Y or presses Enter.

## PARAMETERS

### -Caption

Specifies the title shown above the question.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 1
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Default

Specifies the answer selected when Enter is pressed: Yes or No. The default is No.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 2
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Message

Specifies the question.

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

### None

## OUTPUTS

### System.Boolean

## NOTES

## RELATED LINKS
