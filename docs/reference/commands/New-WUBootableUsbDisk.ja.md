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

ISO イメージを USB ディスクに書き込み、UEFI のブートメディアを作成する。

## SYNTAX

### __AllParameterSets

```
New-WUBootableUsbDisk [-ImagePath] <string> [[-DiskNumber] <int>] [-PassThru] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION

ISO イメージをマウントし、USB ディスクを消去し、MBR のディスクに一つの FAT32 パーティションを作成して、ISO の内容をコピーする。ディスク上の全てのデータは失われる。-Confirm:$false を指定しない限り、このコマンドは確認を求める。ディスクを消去する前に ISO イメージを確認する。ISO イメージは、EFI\BOOT に UEFI のブートローダーを含み、パーティションに収まる必要がある。4 GB より大きい sources\install.wim ファイルは install.swm ファイルに分割する。その他の 4 GB より大きいファイルは拒否する。ボリュームのラベルには、ISO のラベルの先頭 11 文字を使う。このメディアは UEFI のファームウェアでだけ起動する。レガシー BIOS での起動及びセクター単位のイメージの書き込みはサポートしない。USB で接続されていないディスク及び実行中の Windows を含むディスクは拒否する。このコマンドは管理者権限のセッションで実行する。

## EXAMPLES

### 例 1

```powershell
New-WUBootableUsbDisk -ImagePath '.\ubuntu-24.04-live-server-amd64.iso'
```

確認の後、接続されている唯一の USB ディスクを消去し、ISO イメージを書き込む。

### 例 2

```powershell
New-WUBootableUsbDisk -ImagePath '.\ubuntu-24.04-live-server-amd64.iso' -DiskNumber 1 -Confirm:$false
```

確認を求めずに、USB ディスク 1 を消去し、ISO イメージを書き込む。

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

書き込む USB ディスクの番号を、Get-Disk が表示する番号で指定する。省略した場合は、接続されている唯一の USB ディスクに書き込む。USB ディスクが一つも接続されていない場合又は二つ以上接続されている場合、このコマンドは失敗する。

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

ISO イメージのパスを指定する。ワイルドカード文字は解釈しない。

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

コピーした ISO の内容を含むボリュームを返す。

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

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

### None

## OUTPUTS

### Microsoft.Management.Infrastructure.CimInstance#ROOT/Microsoft/Windows/Storage/MSFT_Volume

## NOTES

## RELATED LINKS
