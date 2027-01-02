---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Set-WUJavaExtraCaCertificate
---

# Set-WUJavaExtraCaCertificate

## SYNOPSIS

追加のCA証明書をJAVA_HOMEのトラストストアにインポートし、JAVA_TOOL_OPTIONSを構成する。

## SYNTAX

### __AllParameterSets

```
Set-WUJavaExtraCaCertificate [-LiteralPath] <string> [-Scope <string[]>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION

指定したCRTの証明書をJAVA_HOMEの下のcacertsファイルにインポートし、選択したスコープで、そのトラストストアを使うようにJAVA_TOOL_OPTIONSを設定する。JAVA_HOMEは、Javaのアプリケーションが使うJavaのインストールを指している必要がある。

Android StudioはJAVA_HOMEではなく同梱のJavaランタイムを使うことがあるので、Android StudioにはWindowsのルート証明書ストアを推奨しない。

## EXAMPLES

### 例1

```powershell
Set-WUJavaExtraCaCertificate -LiteralPath "$env:USERPROFILE\.certs\extra-ca-certs.crt"
```

現在のユーザーについて、証明書をJAVA_HOMEのcacertsにインポートし、JAVA_TOOL_OPTIONSを構成する。

## PARAMETERS

### -Confirm

コマンドレットを実行する前に確認を求める。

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

CRT形式の追加のCA証明書のファイルを指定する。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- Path
- PSPath
- LP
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

### -Scope

Process、User及びMachineのうち一つ以上を指定する。既定値はUserである。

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

### -WhatIf

コマンドレットを実行した場合の動作を表示する。コマンドレットは実行しない。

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

このコマンドレットは、共通パラメーター-Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction及び-WarningVariableをサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216)に記載している。

## INPUTS

### None

## OUTPUTS

### None

## NOTES

## RELATED LINKS
