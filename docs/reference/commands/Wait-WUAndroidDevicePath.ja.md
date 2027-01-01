---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Wait-WUAndroidDevicePath
---

# Wait-WUAndroidDevicePath

## SYNOPSIS

Android デバイス上にパスが存在するようになるまで待つ。

## SYNTAX

### __AllParameterSets

```
Wait-WUAndroidDevicePath [-DevicePath] <string> [[-Serial] <string>] [[-TimeoutSeconds] <int>]
 [<CommonParameters>]
```

## DESCRIPTION

Android デバイス上にパスが存在するようになるまで待つ。

## EXAMPLES

### 例 1

```powershell
Wait-WUAndroidDevicePath -DevicePath /sdcard/example.txt
```

Android デバイス上にパスが存在するようになるまで待つ。

## PARAMETERS

### -DevicePath

Android デバイス上の絶対パスを指定する。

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

### -Serial

ADB デバイスのシリアル番号を指定する。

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

### -TimeoutSeconds

最大の待ち時間を秒単位で指定する。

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

### CommonParameters

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

## OUTPUTS

## NOTES

## RELATED LINKS
