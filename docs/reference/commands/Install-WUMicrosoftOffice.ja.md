---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Install-WUMicrosoftOffice
---

# Install-WUMicrosoftOffice

## SYNOPSIS

Microsoft 365 Apps、又は Office 展開ツールの構成を指定した Office をインストールする。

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

パラメーターを指定しない場合は、WinGet から Microsoft 365 Apps for enterprise（`O365ProPlusRetail`）を Windows の表示言語でインストールする。WinGet パッケージの標準の構成は、Windows インストーラー（MSI）でインストールした Office も削除する。

ほかの Office 製品をインストールする場合や構成を変える場合は、`-ConfigurationPath` で Office 展開ツールの構成ファイルを指定する。

## EXAMPLES

### 例 1

```powershell
Install-WUMicrosoftOffice
```

WinGet から Microsoft 365 Apps をインストールする。

### 例 2

```powershell
Install-WUMicrosoftOffice -ConfigurationPath '.\office.xml'
```

`office.xml` の構成で Office をインストールする。

## PARAMETERS

### -ConfigurationPath

インストーラーの構成ファイルを指定する。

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

### -SetupPath

既存の Office 展開ツールの setup.exe を指定する。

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

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

## OUTPUTS

## NOTES

## RELATED LINKS
