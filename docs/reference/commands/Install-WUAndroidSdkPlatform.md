---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Install-WUAndroidSdkPlatform
---

# Install-WUAndroidSdkPlatform

## SYNOPSIS

Installs an Android SDK Platform package for an API level.

## SYNTAX

### __AllParameterSets

```
Install-WUAndroidSdkPlatform [-ApiVersion] <string> [[-PackageVersion] <string>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

Installs the Android SDK Platform package selected by the Android CLI in $env:ANDROID_HOME. An explicit package version is installed even when another version is present.

## EXAMPLES

### Example 1

```powershell
Install-WUAndroidSdkPlatform -ApiVersion 36
```

Installs the SDK Platform package for API level 36 when it is missing.

### Example 2

```powershell
Install-WUAndroidSdkPlatform -ApiVersion 36 -PackageVersion '2.0.0'
```

Installs SDK Platform package version 2.0.0 for API level 36.

## PARAMETERS

### -ApiVersion

Specifies the Android API level of the SDK Platform package.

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

### -PackageVersion

Specifies the three-part SDK Platform package version to install. When omitted, an existing android.jar is kept.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- PlatformPackageVersion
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
