---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: New-WUAndroidEmulator
---

# New-WUAndroidEmulator

## SYNOPSIS

Creates an Android virtual device using the latest available Pixel by default.

## SYNTAX

### __AllParameterSets

```
New-WUAndroidEmulator [[-Name] <string>] [[-Device] <string>] [[-PlatformVersion] <int>]
 [[-SystemImageVersion] <string>] [[-SystemImageTag] <string>] [[-Abi] <string>] [-Force] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

Uses Android CLI to install a system image and avdmanager to create an AVD. By default, selects the greatest numbered standard Pixel profile provided by the installed tools, the greatest stable API available for the requested image tag and ABI, and its latest system image package version. Existing AVDs are preserved unless Force is specified. Android CLI and avdmanager must be available on PATH. Java and Android SDK Command-Line Tools must be installed. Does not boot the emulator or change installed SDK tool versions.

## EXAMPLES

### Example 1

```powershell
New-WUAndroidEmulator
```

Creates an AVD for the newest available standard Pixel and stable Android API.

### Example 2

```powershell
New-WUAndroidEmulator -Name 'App_API_35' -Device 'pixel_8' -PlatformVersion 35 -SystemImageTag google_apis_playstore
```

Creates a Pixel 8 AVD running Android API 35 with Google Play.

### Example 3

```powershell
New-WUAndroidEmulator -PlatformVersion 29 -SystemImageTag default -SystemImageVersion '8.0.0'
```

Creates an AVD using Android API 29 and version 8.0.0 of its default x86_64 system image package, provided that version is available.

### Example 4

```powershell
New-WUAndroidEmulator -Name 'Preview' -PlatformVersion 35 -WhatIf
```

Previews creation without installing a system image or creating an AVD.

## PARAMETERS

### -Abi

Specifies the system image CPU ABI. Defaults to x86_64.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 5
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

### -Device

Specifies an avdmanager device ID. Defaults to the newest standard Pixel profile (pixel_N). Update Command-Line Tools to obtain newer profiles.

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

### -Force

Allows avdmanager to replace an existing AVD with the selected name.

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

### -Name

Specifies the AVD name. Defaults to DEVICE_API_VERSION after resolving the device and API.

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

### -PlatformVersion

Specifies the Android API level. Defaults to the greatest stable available API for the selected tag and ABI.

```yaml
Type: System.Int32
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

### -SystemImageTag

Specifies the image variant, such as google_apis, google_apis_playstore, or default. Defaults to google_apis.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 4
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SystemImageVersion

Specifies the three-part system image package version reported by android sdk list --all --all-versions, independently of the API level. Defaults to the latest available version for the selected API, tag, and ABI. An explicit version allows Android CLI to downgrade the shared SDK image package; other AVDs using that package also use the selected version.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 3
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

### System.Management.Automation.PSCustomObject

## NOTES

## RELATED LINKS
