---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Start-WUPSScriptAsAdmin
---

# Start-WUPSScriptAsAdmin

## SYNOPSIS

PowerShellスクリプトを管理者として開始する。

## SYNTAX

### Path (Default)

```
Start-WUPSScriptAsAdmin [-Path] <string> [-ArgumentList <string[]>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### LiteralPath

```
Start-WUPSScriptAsAdmin -LiteralPath <string> [-ArgumentList <string[]>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION

.ps1ファイルを検証し、RunAs動詞を指定したStart-Processを使って、別のWindows PowerShellのプロセスで開始する。スクリプトの引数はコマンドにエンコードするので、各文字列の値はそのまま保たれる。

## EXAMPLES

### 例1

```powershell
Start-WUPSScriptAsAdmin -Path '.\setup.ps1' -ArgumentList 'install', 'C:\Program Files\My App'
```

管理者権限のWindows PowerShellのプロセスでsetup.ps1を開始する。

### 例2

```powershell
Start-WUPSScriptAsAdmin -Path '.\setup.ps1' -WhatIf
```

プロセスを開始せずに、setup.ps1を検証し、管理者権限での開始の操作を表示する。

### 例3

```powershell
Start-WUPSScriptAsAdmin -Path '.\setup.txt'
```

入力ファイルの拡張子が.ps1でないので、エラーを報告する。

### 例4

```powershell
Start-WUPSScriptAsAdmin -LiteralPath '.\setup[local].ps1'
```

管理者権限のWindows PowerShellのプロセスで、正確に指定したスクリプトファイルを開始する。

## PARAMETERS

### -ArgumentList

スクリプトに渡す文字列の引数を、元の順序で指定する。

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

開始する.ps1ファイルを、ワイルドカードとして解釈せずに指定する。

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
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Path

開始する.ps1ファイルを指定する。ワイルドカードは、ちょうど一つのファイルに解決される場合に使える。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: true
Aliases:
- FullName
ParameterSets:
- Name: Path
  Position: 0
  IsRequired: true
  ValueFromPipeline: true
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

### None

## NOTES

## RELATED LINKS
