---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Install-WUMonaspace
---

# Install-WUMonaspace

## SYNOPSIS

Installs the Monaspace variable fonts for the current user.

## SYNTAX

### __AllParameterSets

```
Install-WUMonaspace [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

Downloads the Monaspace 1.400 variable fonts from the GitHub Next release, checks the SHA-256 digest of the package, and installs the five families for the current Windows user: Neon, Argon, Xenon, Radon, and Krypton. Each variable font contains every weight and width. The fonts are loaded into the current session, so most apps can use them without signing out. The font directory requires no elevation.

## EXAMPLES

### Example 1

```powershell
Install-WUMonaspace
```

Installs the Monaspace fonts for the current user.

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
