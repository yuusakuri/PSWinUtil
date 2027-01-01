---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Set-WUEnvironmentVariable
---

# Set-WUEnvironmentVariable

## SYNOPSIS

選択した Process、User 又は Machine のスコープに環境変数を設定する。

## SYNTAX

### ByName (Default)

```
Set-WUEnvironmentVariable [-Name] <string> [-Value] <Object> [-Scope <string[]>] [-PassThru]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

### ByFile

```
Set-WUEnvironmentVariable [-Path] <string[]> [-Scope <string[]>] [-PassThru] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### ByLiteralFile

```
Set-WUEnvironmentVariable -LiteralPath <string[]> [-Scope <string[]>] [-PassThru] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

名前及び値から環境変数を設定するか、又は PowerShell のデータファイルから変数を読み取る。null 又は空の値を指定すると、名前を指定した変数を削除する。データファイルのルートは Hashtable である必要がある。各キーは環境変数の名前で、各値は文字列である必要がある。Process の変更は、現在の PowerShell のプロセスにだけ影響する。User 及び Machine の変更は永続的である。Machine の変更では、管理者権限のプロセスを開始しない。

## EXAMPLES

### 例 1

```powershell
Set-WUEnvironmentVariable -Name 'MY_TOOL_HOME' -Value 'C:\Tools' -Scope User
```

現在のユーザーに MY_TOOL_HOME を設定する。

### 例 2

```powershell
Set-WUEnvironmentVariable -Name 'MY_TOOL_HOME' -Value $null -Scope User
```

現在のユーザーの環境から MY_TOOL_HOME を削除する。

### 例 3

```powershell
Set-WUEnvironmentVariable -Path '.\environment.psd1' -Scope User -WhatIf
```

environment.psd1 から読み取って現在のユーザーに設定する変数を表示する。

### 例 4

```powershell
Set-WUEnvironmentVariable -Name 'MY_TOOL_HOME' -Value 'C:\Tools' -Scope Process, User
```

現在のプロセス及び現在のユーザーの環境に MY_TOOL_HOME を設定する。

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

一つ以上の .psd1 ファイルを、ワイルドカードとして解釈せずに指定する。各ファイルは、環境変数の名前をキー、文字列を値とする Hashtable を含む必要がある。

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- PSPath
- LP
ParameterSets:
- Name: ByLiteralFile
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Name

環境変数の名前を指定する。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: ByName
  Position: 0
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -PassThru

各変数を設定した後に、名前、保存した値及びスコープを返す。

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

### -Path

一つ以上の .psd1 ファイルを指定する。各ファイルは、環境変数の名前をキー、文字列を値とする Hashtable を含む必要がある。ワイルドカードを使える。

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: true
Aliases: []
ParameterSets:
- Name: ByFile
  Position: 0
  IsRequired: true
  ValueFromPipeline: true
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Scope

Process、User 及び Machine のうち一つ以上を指定する。既定値は Process である。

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

### -Value

環境変数の値を指定する。%NAME% の参照を含む User 及び Machine の値は展開可能な文字列として保存し、その他の値は通常の文字列として保存する。null 又は空の値を指定すると、変数を削除する。

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: ByName
  Position: 1
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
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

### System.String

## OUTPUTS

### System.Management.Automation.PSCustomObject

## NOTES

## RELATED LINKS
