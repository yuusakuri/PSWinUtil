---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: New-WUBootableUsbDisk
---

# New-WUBootableUsbDisk

## SYNOPSIS

ISOイメージをUSBディスクに書き込み、UEFIのブートメディアを作成する。

## SYNTAX

### __AllParameterSets

```
New-WUBootableUsbDisk [-ImagePath] <string> [[-DiskNumber] <int>] [-PassThru] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION

ISOイメージをマウントし、USBディスクを消去し、MBRのディスクに一つのFAT32パーティションを作成して、ISOの内容をコピーする。ディスク上の全てのデータは失われる。-Confirm:$falseを指定しない限り、このコマンドは確認を求める。ディスクを消去する前にISOイメージを確認する。ISOイメージは、EFI\BOOTにUEFIのブートローダーを含み、パーティションに収まる必要がある。4 GBより大きいsources\install.wimファイルはinstall.swmファイルに分割する。その他の4 GBより大きいファイルは拒否する。ボリュームのラベルには、ISOのラベルの先頭11文字を使う。このメディアはUEFIのファームウェアでだけ起動する。レガシーBIOSでの起動及びセクター単位のイメージの書き込みはサポートしない。USBで接続されていないディスク及び実行中のWindowsを含むディスクは拒否する。このコマンドは管理者権限のセッションで実行する。

## EXAMPLES

### 例1

```powershell
New-WUBootableUsbDisk -ImagePath '.\ubuntu-24.04-live-server-amd64.iso'
```

確認の後、接続されている唯一のUSBディスクを消去し、ISOイメージを書き込む。

### 例2

```powershell
New-WUBootableUsbDisk -ImagePath '.\ubuntu-24.04-live-server-amd64.iso' -DiskNumber 1 -Confirm:$false
```

確認を求めずに、USBディスク1を消去し、ISOイメージを書き込む。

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

### -DiskNumber

書き込むUSBディスクの番号を、Get-Diskが表示する番号で指定する。省略した場合は、接続されている唯一のUSBディスクに書き込む。USBディスクが一つも接続されていない場合又は二つ以上接続されている場合、このコマンドは失敗する。

```yaml
Type: System.Int32
DefaultValue: ''
SupportsWildcards: false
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

### -ImagePath

ISOイメージのパスを指定する。ワイルドカード文字は解釈しない。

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

### -PassThru

コピーしたISOの内容を含むボリュームを返す。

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

### None

## OUTPUTS

### Microsoft.Management.Infrastructure.CimInstance#ROOT/Microsoft/Windows/Storage/MSFT_Volume

## NOTES

## RELATED LINKS
