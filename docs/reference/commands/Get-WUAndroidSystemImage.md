---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUAndroidSystemImage
---

# Get-WUAndroidSystemImage

## SYNOPSIS

Gets available Android system image packages.

## SYNTAX

### __AllParameterSets

```
Get-WUAndroidSystemImage [[-PlatformVersion] <int>] [[-SystemImageTag] <string>] [[-Abi] <string>]
 [<CommonParameters>]
```

## DESCRIPTION

Gets stable Android system image packages reported by the Android SDK for the selected image tag, ABI, and optional API level.

## EXAMPLES

### Example 1

```powershell
Get-WUAndroidSystemImage
```

Lists stable system image packages available in the Android SDK.

### Example 2

```powershell
Get-WUAndroidSystemImage -PlatformVersion 35 -SystemImageTag google_apis -Abi x86_64
```

Lists stable x86_64 Google APIs images for Android API 35.

## PARAMETERS

### -Abi

Specifies a system image CPU ABI.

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

### -PlatformVersion

Specifies an Android API level to include.

```yaml
Type: System.Int32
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

### -SystemImageTag

Specifies an image variant such as google_apis, google_apis_playstore, or default.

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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

### None

## OUTPUTS

### PSWinUtil.AndroidSystemImage

## NOTES

## RELATED LINKS
