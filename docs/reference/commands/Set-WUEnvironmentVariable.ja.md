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

選択したProcess、User又はMachineのスコープに環境変数を設定する。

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

名前及び値から環境変数を設定するか、又はPowerShellのデータファイルから変数を読み取る。null又は空の値を指定すると、名前を指定した変数を削除する。データファイルのルートはHashtableである必要がある。各キーは環境変数の名前で、各値は文字列である必要がある。Processの変更は、現在のPowerShellのプロセスにだけ影響する。User及びMachineの変更は永続的である。Machineの変更では、管理者権限のプロセスを開始しない。

## EXAMPLES

### 例1

```powershell
Set-WUEnvironmentVariable -Name 'MY_TOOL_HOME' -Value 'C:\Tools' -Scope User
```

現在のユーザーにMY_TOOL_HOMEを設定する。

### 例2

```powershell
Set-WUEnvironmentVariable -Name 'MY_TOOL_HOME' -Value $null -Scope User
```

現在のユーザーの環境からMY_TOOL_HOMEを削除する。

### 例3

```powershell
Set-WUEnvironmentVariable -Path '.\environment.psd1' -Scope User -WhatIf
```

environment.psd1から読み取って現在のユーザーに設定する変数を表示する。

### 例4

```powershell
Set-WUEnvironmentVariable -Name 'MY_TOOL_HOME' -Value 'C:\Tools' -Scope Process, User
```

現在のプロセス及び現在のユーザーの環境にMY_TOOL_HOMEを設定する。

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

一つ以上の.psd1ファイルを、ワイルドカードとして解釈せずに指定する。各ファイルは、環境変数の名前をキー、文字列を値とするHashtableを含む必要がある。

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

一つ以上の.psd1ファイルを指定する。各ファイルは、環境変数の名前をキー、文字列を値とするHashtableを含む必要がある。ワイルドカードを使える。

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

Process、User及びMachineのうち一つ以上を指定する。既定値はProcessである。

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

環境変数の値を指定する。%NAME%の参照を含むUser及びMachineの値は展開可能な文字列として保存し、その他の値は通常の文字列として保存する。null又は空の値を指定すると、変数を削除する。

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

このコマンドレットは、共通パラメーター-Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction及び-WarningVariableをサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216)に記載している。

## INPUTS

### System.String

## OUTPUTS

### System.Management.Automation.PSCustomObject

## NOTES

## RELATED LINKS
