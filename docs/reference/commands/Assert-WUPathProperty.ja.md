---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Assert-WUPathProperty
---

# Assert-WUPathProperty

## SYNOPSIS

解決した PowerShell のパスが、存在及び項目の種類の要件を満たすかを検証する。

## SYNTAX

### Path (Default)

```
Assert-WUPathProperty [-Path] <string[]> [-Leaf] [-Container] [-AllowNonExisting]
 [<CommonParameters>]
```

### LiteralPath

```
Assert-WUPathProperty -LiteralPath <string[]> [-Leaf] [-Container] [-AllowNonExisting]
 [<CommonParameters>]
```

## DESCRIPTION

Test-WUPathProperty で PowerShell のパスを検査し、パスが選択したプロバイダーの項目の種類に一致しない場合にエラーを報告する。AllowNonExisting を指定すると、存在しないパスを許可し、存在するパスは引き続き検証する。検査に成功した場合は何も出力しない。

## EXAMPLES

### 例 1

```powershell
Assert-WUPathProperty -Path '.\settings.json' -Leaf
```

settings.json がリーフ項目の場合、何も出力せずに完了する。

### 例 2

```powershell
Assert-WUPathProperty -Path '.\certificates\*.pem' -Leaf
```

一致する全てのパスがリーフ項目の場合、何も出力せずに完了する。

### 例 3

```powershell
Assert-WUPathProperty -LiteralPath 'Env:\PATH' -Leaf
```

PATH は Environment プロバイダーのリーフ項目なので、何も出力せずに完了する。

### 例 4

```powershell
Assert-WUPathProperty -Path '.\missing'
```

パスが存在しないので、エラーを報告する。

### 例 5

```powershell
Assert-WUPathProperty -Path '.\output' -Container -AllowNonExisting
```

output が存在しないか、又は存在するコンテナー項目の場合、何も出力せずに完了する。

## PARAMETERS

### -AllowNonExisting

存在しないパスを許可する。存在するパスは、引き続き選択したプロバイダーの項目の種類に一致する必要がある。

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

### -Container

パスがプロバイダーのコンテナー項目を示すことを要求する。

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

### -Leaf

パスがプロバイダーのリーフ項目を示すことを要求する。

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

ワイルドカードとして解釈せずに検査する、一つ以上の PowerShell のパスを指定する。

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

検査する一つ以上の PowerShell のパスを指定する。ワイルドカードを使える。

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

### None

## NOTES

## RELATED LINKS
