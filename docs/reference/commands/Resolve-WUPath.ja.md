---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Resolve-WUPath
---

# Resolve-WUPath

## SYNOPSIS

PowerShell のパスを解決し、必要に応じて結果が一つであることを強制する。

## SYNTAX

### Path (Default)

```
Resolve-WUPath [-Path] <string[]> [-Relative] [-Credential <pscredential>] [-DenyMultiplePaths]
 [<CommonParameters>]
```

### LiteralPath

```
Resolve-WUPath -LiteralPath <string[]> [-Relative] [-Credential <pscredential>] [-DenyMultiplePaths]
 [<CommonParameters>]
```

## DESCRIPTION

Resolve-Path をラップし、ワイルドカード、リテラルパス、パイプライン、相対パス及び資格情報の動作をそのまま保つ。DenyMultiplePaths では、呼び出し全体がちょうど一つの結果に解決されることを要求する。

## EXAMPLES

### 例 1

```powershell
Resolve-WUPath -Path '.\certificates\*.pem'
```

一致する全ての証明書のパスを返す。

### 例 2

```powershell
Resolve-WUPath -Path '.\certificates\*.pem' -DenyMultiplePaths
```

ちょうど一つのファイルが一致する場合はその証明書のパスを返し、それ以外の場合はエラーを報告する。

## PARAMETERS

### -Credential

パスを解決するときに、プロバイダーがサポートする資格情報を指定する。

```yaml
Type: System.Management.Automation.PSCredential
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

### -DenyMultiplePaths

呼び出し全体がちょうど一つのパスに解決されることを要求する。結果がない場合は ItemNotFoundException を、二つ以上の結果がある場合は ArgumentException を発生させる。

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

解決する一つ以上のパスを、ワイルドカードとして解釈せずに指定する。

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

解決する一つ以上のパスを指定する。ワイルドカードを使える。

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: true
Aliases: []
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

### -Relative

解決した各パスを、現在の場所からの相対パスで返す。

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

### CommonParameters

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

### System.String

## OUTPUTS

### System.Management.Automation.PathInfo

### System.String

## NOTES

## RELATED LINKS
