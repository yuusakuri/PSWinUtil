---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Start-WUPSScriptAsAdmin
---

# Start-WUPSScriptAsAdmin

## SYNOPSIS

Starts a PowerShell script as an administrator.

## SYNTAX

### Path (Default)

```
Start-WUPSScriptAsAdmin [-Path] <string> [-ArgumentList <string[]>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### LiteralPath

```
Start-WUPSScriptAsAdmin -LiteralPath <string> [-ArgumentList <string[]>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION

Validates a .ps1 file and starts it in a separate Windows PowerShell process by using Start-Process with the RunAs verb. Script arguments are encoded into the command so each string value is preserved.

## EXAMPLES

### Example 1

```powershell
Start-WUPSScriptAsAdmin -Path '.\setup.ps1' -ArgumentList 'install', 'C:\Program Files\My App'
```

Starts setup.ps1 in an elevated Windows PowerShell process.

### Example 2

```powershell
Start-WUPSScriptAsAdmin -Path '.\setup.ps1' -WhatIf
```

Validates setup.ps1 and shows the elevated start operation without starting a process.

### Example 3

```powershell
Start-WUPSScriptAsAdmin -Path '.\setup.txt'
```

Reports an error because the input file does not use the .ps1 extension.

### Example 4

```powershell
Start-WUPSScriptAsAdmin -LiteralPath '.\setup[local].ps1'
```

Starts the exact script file in an elevated Windows PowerShell process.

## PARAMETERS

### -ArgumentList

Specifies string arguments passed to the script in their original order.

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

### -LiteralPath

Specifies the .ps1 file to start without wildcard interpretation.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- PSPath
- LP
ParameterSets:
- Name: LiteralPath
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Path

Specifies the .ps1 file to start. Wildcards are supported when they resolve to exactly one file.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: true
Aliases:
- FullName
ParameterSets:
- Name: Path
  Position: 0
  IsRequired: true
  ValueFromPipeline: true
  ValueFromPipelineByPropertyName: true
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
