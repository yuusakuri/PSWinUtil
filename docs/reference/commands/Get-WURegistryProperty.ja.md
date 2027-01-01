---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WURegistryProperty
---

# Get-WURegistryProperty

## SYNOPSIS

名前付きのレジストリ値及びそのレジストリのデータ型を読み取る。

## SYNTAX

### __AllParameterSets

```
Get-WURegistryProperty [-Path] <string> [-Name] <string> [<CommonParameters>]
```

## DESCRIPTION

名前付きのレジストリのプロパティを一つ、そのレジストリ値の型と共に取得する。キー又はプロパティが存在しない場合は何も出力しない。

## EXAMPLES

### 例 1

```powershell
Get-WURegistryProperty -Path 'Registry::HKEY_CURRENT_USER\Software\Example' -Name 'Enabled'
```

Enabled というレジストリのプロパティを取得する。

## PARAMETERS

### -Name

レジストリのプロパティの名前を指定する。空の文字列を指定すると既定値を選択する。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 1
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Path

レジストリプロバイダーのパスを指定する。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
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

### None

## OUTPUTS

### System.Management.Automation.PSCustomObject

## NOTES

## RELATED LINKS
