---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Assert-WUPSScript
---

# Assert-WUPSScript

## SYNOPSIS

PowerShellスクリプトに構文エラーがある場合に例外をスローする。

## SYNTAX

### Script (Default)

```
Assert-WUPSScript [-Script] <string[]> [<CommonParameters>]
```

### Path

```
Assert-WUPSScript [-Path] <string[]> [<CommonParameters>]
```

### LiteralPath

```
Assert-WUPSScript -LiteralPath <string[]> [<CommonParameters>]
```

## DESCRIPTION

現在のPowerShellプロセスのパーサーを使うTest-WUPSScriptで検査する。パーサーのエラーはエラーとして報告する。検査に成功した場合は何も出力しない。

## EXAMPLES

### 例1

```powershell
Assert-WUPSScript -Path '.\install.ps1'
```

install.ps1の構文が正しい場合、何も出力せずに完了する。

### 例2

```powershell
Assert-WUPSScript -Script 'if ('
```

不完全なステートメントについて、パーサーのエラーを報告する。

### 例3

```powershell
Assert-WUPSScript -LiteralPath '.\install[local].ps1'
```

指定したスクリプトファイルの構文が正しい場合、何も出力せずに完了する。

## PARAMETERS

### -LiteralPath

ワイルドカードとして解釈せずに解析する、一つ以上のPowerShellスクリプトファイルを指定する。

```yaml
Type: System.String[]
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
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Path

解析する一つ以上のPowerShellスクリプトファイルを指定する。ワイルドカードを使える。

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: true
Aliases:
- FullName
ParameterSets:
- Name: Path
  Position: 0
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Script

解析するPowerShellスクリプトのテキストを指定する。

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- Command
ParameterSets:
- Name: Script
  Position: 0
  IsRequired: true
  ValueFromPipeline: true
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### CommonParameters

このコマンドレットは、共通パラメーター-Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction及び-WarningVariableをサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216)に記載している。

## INPUTS

### System.String

## OUTPUTS

### None

## NOTES

## RELATED LINKS
