---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUSshPrivateKeyFile
---

# Get-WUSshPrivateKeyFile

## SYNOPSIS

サポートしている SSH の秘密鍵のヘッダーを持つファイルを一覧表示する。

## SYNTAX

### __AllParameterSets

```
Get-WUSshPrivateKeyFile [[-LiteralPath] <string>] [<CommonParameters>]
```

## DESCRIPTION

サポートしている SSH の秘密鍵のヘッダーを持つファイルを一覧表示する。

## EXAMPLES

### 例 1

```powershell
Get-WUSshPrivateKeyFile
```

サポートしている SSH の秘密鍵のヘッダーを持つファイルを一覧表示する。

## PARAMETERS

### -LiteralPath

ワイルドカードを展開しないファイルシステムのパスを指定する。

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

### CommonParameters

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

## OUTPUTS

### System.IO.FileInfo

## NOTES

## RELATED LINKS
