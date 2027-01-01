---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUFileTreeWithContent
---

# Get-WUFileTreeWithContent

## SYNOPSIS

ファイルツリーを一覧表示し、各ファイルの UTF-8 のテキストの内容を読み取る。

## SYNTAX

### Path (Default)

```
Get-WUFileTreeWithContent [[-Path] <string[]>] [-MinDepth <int>] [-MaxDepth <int>] [-AsXml]
 [<CommonParameters>]
```

### LiteralPath

```
Get-WUFileTreeWithContent [-LiteralPath] <string[]> [-MinDepth <int>] [-MaxDepth <int>] [-AsXml]
 [<CommonParameters>]
```

## DESCRIPTION

一つ以上のパスからファイル及びディレクトリを取得する。Path ではワイルドカードを使えるが、LiteralPath では正確なパスを使う。ディレクトリの子は再帰的に読み取る。既定では、各項目を PSWinUtil.FileTreeContent オブジェクトとして返す。テキストファイルは厳密な UTF-8 のデコードで読み取る。有効な UTF-8 でないファイル又は null 文字を含むファイルは、Content の値を null として返す。

AsXml を指定した場合、このコマンドは documents の開始要素、各項目についてエスケープした一つの document 要素、及び documents の終了要素を書き出す。各 XML の断片は、それぞれ別のパイプラインの値になる。ディレクトリのシンボリックリンク又はジャンクションは返すが、その中はたどらない。

## EXAMPLES

### 例 1

```powershell
Get-WUFileTreeWithContent
```

現在の場所の下にある項目を取得する。

### 例 2

```powershell
Get-WUFileTreeWithContent -LiteralPath 'C:\MyProject\src' -MaxDepth 3
```

深さ 1 から深さ 3 までの項目のオブジェクトを取得する。

### 例 3

```powershell
Get-WUFileTreeWithContent -LiteralPath 'C:\MyProject\src' -MinDepth 0 -MaxDepth 3 -AsXml
```

入力したディレクトリ及びその子孫を XML の断片として取得する。

### 例 4

```powershell
Get-WUFileTreeWithContent -Path 'C:\MyProject\src\*.ps1'
```

ワイルドカードを含むパスで選択した各 PowerShell スクリプトを取得する。

## PARAMETERS

### -AsXml

PSWinUtil.FileTreeContent オブジェクトの代わりに、エスケープした XML の断片を書き出す。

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

### -LiteralPath

一つ以上のファイルシステムのパスをそのまま指定する。ワイルドカードは使えない。

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- PSPath
- LP
ParameterSets:
- Name: LiteralPath
  Position: 0
  IsRequired: true
  ValueFromPipeline: true
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -MaxDepth

返すディレクトリの最大の深さを指定する。0 を指定すると最大の深さを制限しない。既定値は 2147483647 で、実質的に無制限である。このパラメーターは、直接指定したファイルを除外しない。

```yaml
Type: System.Int32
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

### -MinDepth

返すディレクトリの最小の深さを指定する。入力したディレクトリの深さは 0、その直下の子の深さは 1 である。既定値は 1 である。このパラメーターは、直接指定したファイルを除外しない。

```yaml
Type: System.Int32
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

### -Path

一つ以上のファイルシステムのパスを指定する。ワイルドカードを使える。既定値は現在の場所である。

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: true
Aliases: []
ParameterSets:
- Name: Path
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

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

### System.String

## OUTPUTS

### PSWinUtil.FileTreeContent

### System.String

## NOTES

## RELATED LINKS
