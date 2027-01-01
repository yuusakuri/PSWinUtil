---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Test-WUPathProperty
---

# Test-WUPathProperty

## SYNOPSIS

PowerShell のパスが存在し、省略可能な項目の種類の要件に一致するかをテストする。

## SYNTAX

### Path (Default)

```
Test-WUPathProperty [-Path] <string[]> [-Leaf] [-Container] [<CommonParameters>]
```

### LiteralPath

```
Test-WUPathProperty -LiteralPath <string[]> [-Leaf] [-Container] [<CommonParameters>]
```

## DESCRIPTION

ワイルドカードを含む Path の値を展開し、解決した各パスについて Boolean 値を返す。LiteralPath の値は、ワイルドカードとして解釈せずにテストする。存在しないパス又は一致しないパターンでは false を返す。既存のパスについては、プロバイダーの項目の種類もテストできる。

## EXAMPLES

### 例 1

```powershell
Test-WUPathProperty -Path '.\settings.json' -Leaf
```

settings.json がリーフ項目として存在する場合に true を返す。

### 例 2

```powershell
Test-WUPathProperty -Path '.\certificates\*.pem' -Leaf
```

一致する各リーフ項目について、一つの Boolean 値を返す。

### 例 3

```powershell
Test-WUPathProperty -LiteralPath 'Env:\PATH' -Leaf
```

PATH は Environment プロバイダーのリーフ項目なので、true を返す。

### 例 4

```powershell
Test-WUPathProperty -Path '.\missing'
```

パスが存在しない場合に false を返す。

## PARAMETERS

### -Container

パスがプロバイダーのコンテナー項目を指しているかをテストする。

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

パスがプロバイダーのリーフ項目を指しているかをテストする。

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

テストする一つ以上の PowerShell のパスを、ワイルドカードとして解釈せずに指定する。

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

テストする一つ以上の PowerShell のパスを指定する。ワイルドカードを使える。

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

### System.Boolean

## NOTES

## RELATED LINKS
