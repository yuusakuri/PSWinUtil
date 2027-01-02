---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Set-WUNodeExtraCaCertificate
---

# Set-WUNodeExtraCaCertificate

## SYNOPSIS

Node.jsの追加のCA証明書の環境変数を設定する。

## SYNTAX

### Path (Default)

```
Set-WUNodeExtraCaCertificate [-Path] <string> [-Scope <string[]>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### LiteralPath

```
Set-WUNodeExtraCaCertificate -LiteralPath <string> [-Scope <string[]>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION

NODE_EXTRA_CA_CERTSに、証明書バンドルのファイルの完全修飾のパスを設定する。環境変数を更新した後に起動したNode.js及びnpmのプロセスは、追加のCA証明書を使う。ファイルは既に存在し、PEM形式の信頼する証明書を一つ以上含む必要がある。

## EXAMPLES

### 例1

```powershell
Set-WUNodeExtraCaCertificate -Path 'C:\Certificates\AdditionalRootCA.pem'
```

指定したCA証明書のファイルをNode.js及びnpm用に構成する。

### 例2

```powershell
Set-WUNodeExtraCaCertificate -LiteralPath 'C:\Certificates\AdditionalRoot[1].pem' -Scope Process, User
```

現在のプロセス及び現在のユーザーの環境に、正確に指定したCA証明書のファイルを構成する。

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

一つ以上の追加の信頼するCA証明書を含むPEMファイルを、ワイルドカードとして解釈せずに指定する。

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
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Path

一つ以上の追加の信頼するCA証明書を含むPEMファイルを指定する。ワイルドカードは、ちょうど一つのファイルに解決される場合に使える。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: true
Aliases: []
ParameterSets:
- Name: Path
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

Process、User及びMachineのうち一つ以上を指定する。既定値はUserである。Machineの変更では、管理者権限のプロセスを開始しない。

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
