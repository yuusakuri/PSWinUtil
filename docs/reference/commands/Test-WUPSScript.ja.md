---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Test-WUPSScript
---

# Test-WUPSScript

## SYNOPSIS

PowerShell スクリプトの構文をテストする。

## SYNTAX

### Script (Default)

```
Test-WUPSScript [-Script] <string[]> [-Detailed] [<CommonParameters>]
```

### Path

```
Test-WUPSScript [-Path] <string[]> [-Detailed] [<CommonParameters>]
```

### LiteralPath

```
Test-WUPSScript -LiteralPath <string[]> [-Detailed] [<CommonParameters>]
```

## DESCRIPTION

現在の PowerShell のプロセスのパーサーを使って、ファイル又はスクリプトのテキストをテストする。Path ではワイルドカードを使えるが、LiteralPath では正確なパスを使う。既定の結果は Boolean である。詳細な結果には、パーサーのエラー及びそのソース上の位置を含む。

## EXAMPLES

### 例 1

```powershell
Test-WUPSScript -Script 'Get-Item -Path .'
```

スクリプトのテキストの構文が有効なので、true を返す。

### 例 2

```powershell
Test-WUPSScript -Script 'if (' -Detailed
```

パーサーのエラーを含む詳細な結果を返す。

### 例 3

```powershell
Test-WUPSScript -LiteralPath '.\build[local].ps1'
```

角かっこをワイルドカードのパターンとして解釈せずに、正確に指定したスクリプトファイルをテストする。

## PARAMETERS

### -Detailed

Boolean 値の代わりに、IsValid、Input 及び Errors を含むオブジェクトを返す。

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

ワイルドカードとして解釈せずに解析する、一つ以上の PowerShell スクリプトファイルを指定する。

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

解析する一つ以上の PowerShell スクリプトファイルを指定する。ワイルドカードを使える。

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

解析する PowerShell スクリプトのテキストを指定する。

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

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

### System.String

## OUTPUTS

### System.Boolean

### System.Management.Automation.PSCustomObject

## NOTES

## RELATED LINKS
