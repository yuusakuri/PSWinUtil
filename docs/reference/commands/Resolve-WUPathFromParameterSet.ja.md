---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Resolve-WUPathFromParameterSet
---

# Resolve-WUPathFromParameterSet

## SYNOPSIS

パラメーターセットで選択したパスを解決する。

## SYNTAX

### __AllParameterSets

```
Resolve-WUPathFromParameterSet [-ParameterSetName] <string> [[-Path] <string[]>]
 [[-LiteralPath] <string[]>] [[-PathSetName] <string[]>] [[-LiteralPathSetName] <string[]>]
 [[-Credential] <pscredential>] [-Relative] [-DenyMultiplePaths] [<CommonParameters>]
```

## DESCRIPTION

アクティブなパラメーターセットの名前から Path 又は LiteralPath を選択し、選択した値を Resolve-WUPath で解決する。各パスのパラメーターは、複数の独自のパラメーターセットの名前で選択できる。

## EXAMPLES

### 例 1

```powershell
Resolve-WUPathFromParameterSet -ParameterSetName 'Path' -Path '.\scripts\*.ps1'
```

Path で選択したスクリプトを解決する。

### 例 2

```powershell
$parameters = @{
    ParameterSetName = 'DestinationLiteralPath'
    LiteralPath = '.\output[1].txt'
    PathSetName = 'SourcePath', 'DestinationPath'
    LiteralPathSetName = 'SourceLiteralPath', 'DestinationLiteralPath'
    DenyMultiplePaths = $true
}
Resolve-WUPathFromParameterSet @parameters
```

複数の独自のパラメーターセットの名前を使って、ちょうど一つのリテラルパスを解決する。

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
  Position: 5
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DenyMultiplePaths

選択した値がちょうど一つのパスに解決されることを要求する。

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

アクティブなセットが LiteralPathSetName と一致する場合に、解決する一つ以上のパスを、ワイルドカードとして解釈せずに指定する。

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- PSPath
- LP
ParameterSets:
- Name: (All)
  Position: 2
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -LiteralPathSetName

LiteralPath を選択する一つ以上のパラメーターセットの名前を指定する。既定値は LiteralPath である。

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 4
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ParameterSetName

アクティブなパラメーターセットの名前を指定する。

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

### -Path

アクティブなセットが PathSetName と一致する場合に、解決する一つ以上のパスを指定する。ワイルドカードを使える。

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: true
Aliases: []
ParameterSets:
- Name: (All)
  Position: 1
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -PathSetName

Path を選択する一つ以上のパラメーターセットの名前を指定する。既定値は Path である。

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 3
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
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

### None

## OUTPUTS

### System.Management.Automation.PathInfo

### System.String

## NOTES

## RELATED LINKS
