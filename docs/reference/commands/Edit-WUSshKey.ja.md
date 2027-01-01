---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Edit-WUSshKey
---

# Edit-WUSshKey

## SYNOPSIS

SSH キーのパスフレーズ又はコメントを変更する。

## SYNTAX

### PassphrasePath (Default)

```
Edit-WUSshKey [-Path] <string> -NewPassphrase <string> -CurrentPassphrase <string> [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

### CommentPath

```
Edit-WUSshKey [-Path] <string> -Comment <string> -CurrentPassphrase <string> [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### CommentLiteralPath

```
Edit-WUSshKey -LiteralPath <string> -Comment <string> -CurrentPassphrase <string> [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

### PassphraseLiteralPath

```
Edit-WUSshKey -LiteralPath <string> -NewPassphrase <string> -CurrentPassphrase <string> [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

既存の秘密鍵に対して ssh-keygen.exe を実行する。パスフレーズの変更とコメントの変更では、別々のパラメーターセットを使う。OpenSSH クライアントは自動ではインストールしない。

## EXAMPLES

### 例 1

```powershell
Edit-WUSshKey -Path '.\id_rsa' -CurrentPassphrase 'old value' -NewPassphrase 'new value'
```

秘密鍵のパスフレーズを変更し、鍵ファイルを返す。

### 例 2

```powershell
Edit-WUSshKey -Path '.\id_rsa' -CurrentPassphrase '' -Comment 'new comment' -WhatIf
```

ssh-keygen.exe を実行せずに、コメントの変更内容を表示する。

### 例 3

```powershell
Edit-WUSshKey -LiteralPath '.\missing-key' -CurrentPassphrase '' -Comment 'new comment'
```

秘密鍵が存在しないので、エラーを報告する。

## PARAMETERS

### -Comment

公開鍵の新しいコメントを指定する。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: CommentLiteralPath
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: CommentPath
  Position: Named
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

### -CurrentPassphrase

現在のパスフレーズを指定する。鍵にパスフレーズがない場合は、空の文字列を使う。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -LiteralPath

既存の秘密鍵ファイルのパスを、ワイルドカードとして解釈せずに指定する。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- PSPath
- LP
ParameterSets:
- Name: CommentLiteralPath
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: PassphraseLiteralPath
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -NewPassphrase

新しいパスフレーズを指定する。空の文字列を指定するとパスフレーズを削除する。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: PassphraseLiteralPath
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: PassphrasePath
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

既存の秘密鍵ファイルのパスを指定する。ワイルドカードは、ちょうど一つのファイルに解決される場合に使える。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: true
Aliases:
- KeyPath
ParameterSets:
- Name: CommentPath
  Position: 0
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: PassphrasePath
  Position: 0
  IsRequired: true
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

### System.IO.FileInfo

## NOTES

## RELATED LINKS
