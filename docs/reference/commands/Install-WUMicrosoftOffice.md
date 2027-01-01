---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Install-WUMicrosoftOffice
---

# Install-WUMicrosoftOffice

## SYNOPSIS

Installs Microsoft 365 Apps, or Office with an Office Deployment Tool configuration.

## SYNTAX

### Default (Default)

```
Install-WUMicrosoftOffice [-WhatIf] [-Confirm] [<CommonParameters>]
```

### Configuration

```
Install-WUMicrosoftOffice [-ConfigurationPath] <string> [[-SetupPath] <string>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION

Without parameters, installs Microsoft 365 Apps for enterprise (`O365ProPlusRetail`) from WinGet in the Windows display language. The default configuration of the WinGet package also removes Office versions that were installed with Windows Installer (MSI).

To install another Office product or change the configuration, specify an Office Deployment Tool configuration file with `-ConfigurationPath`.

## EXAMPLES

### Example 1

```powershell
Install-WUMicrosoftOffice
```

Installs Microsoft 365 Apps from WinGet.

### Example 2

```powershell
Install-WUMicrosoftOffice -ConfigurationPath '.\office.xml'
```

Installs Office with the configuration in `office.xml`.

## PARAMETERS

### -ConfigurationPath

Specifies an installer configuration file.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Configuration
  Position: 0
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

### -SetupPath

Specifies an existing Office Deployment Tool setup.exe.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Configuration
  Position: 1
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

## OUTPUTS

## NOTES

## RELATED LINKS
