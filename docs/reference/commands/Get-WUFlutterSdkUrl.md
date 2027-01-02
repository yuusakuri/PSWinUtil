---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUFlutterSdkUrl
---

# Get-WUFlutterSdkUrl

## SYNOPSIS

Gets a Flutter SDK download URL for Windows.

## SYNTAX

### __AllParameterSets

```
Get-WUFlutterSdkUrl [[-Version] <string>] [-Channel <string>] [-Architecture <string>]
 [<CommonParameters>]
```

## DESCRIPTION

Reads the official Flutter release index and returns the download URL for a Windows Flutter SDK release. When Version is omitted, the current release for the selected channel and architecture is returned.

## EXAMPLES

### Example 1

```powershell
Get-WUFlutterSdkUrl -Version '3.47.1'
```

Returns the stable x64 Flutter SDK 3.47.1 download URL on an x64 computer.

### Example 2

```powershell
Get-WUFlutterSdkUrl -Channel 'beta' -Architecture 'x64'
```

Returns the current beta x64 Flutter SDK download URL.

## PARAMETERS

### -Architecture

Specifies the x64 or arm64 SDK architecture. The default value is detected from the current Windows environment.

```yaml
Type: System.String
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

### -Channel

Specifies the stable or beta release channel. The default value is stable.

```yaml
Type: System.String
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

### -Version

Specifies the Flutter SDK version. An omitted or empty value selects the current release for the requested channel.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: false
  ValueFromPipeline: true
  ValueFromPipelineByPropertyName: true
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
