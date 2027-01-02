---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: https://csrc.nist.gov/projects/crypto-transitions/timelines
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: New-WUSshKey
---

# New-WUSshKey

## SYNOPSIS

WindowsのOpenSSHでSSHキーを作成する。

## SYNTAX

### __AllParameterSets

```
New-WUSshKey [-Path] <string> [-Type <string>] [-Bits <int>] [-Comment <string>]
 [-Passphrase <string>] [-Force] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

ssh-keygen.exeを実行して秘密鍵及び公開鍵を作成する。OpenSSHクライアントは自動ではインストールしない。既存の鍵ファイルがある場合はForceが必要で、ShouldProcessが操作を承認した後にだけ削除する。

Ed25519、ECDSA P-256及びDSAの鍵は作成できない。NISTは、Ed25519及びP-256を非推奨とし、2028年から新しい署名での使用を禁止する。DSAは、OpenSSH 10.0で削除された。ECDSA P-384、ECDSA P-521及びRSAは、耐量子暗号へ移行するまでの間に使用する方式である。NISTは、これらを2029年から非推奨とし、2033年から新しい署名での使用を禁止する予定である。2028年末までに、ML-DSAの鍵に交換する。OpenSSHは、10.7から複合方式の鍵ssh-mldsa87-p384に対応している。期限はNISTの移行期限の一覧に、鍵の種類はOpenSSHのリリースノートに記載されている。

## EXAMPLES

### 例1

```powershell
New-WUSshKey -Path "$env:USERPROFILE\.ssh\id_ecdsa"
```

ECDSA P-384のキーを作成し、秘密鍵のファイルを返す。

### 例2

```powershell
New-WUSshKey -Path '.\id_rsa' -Type rsa -Bits 4096 -WhatIf
```

ファイルを作成せずに、鍵の生成の操作を表示する。

### 例3

```powershell
New-WUSshKey -Path '.\existing-key'
```

existing-key又はexisting-key.pubが既に存在し、Forceを指定していない場合に、エラーを報告する。

## PARAMETERS

### -Bits

鍵のサイズをビット単位で指定する。ECDSAの鍵では384又は521を指定でき、既定値は384である。RSAの鍵では3072以上を指定でき、既定値は3072である。

```yaml
Type: System.Int32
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

### -Comment

公開鍵のコメントを指定する。

```yaml
Type: System.String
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

### -Force

既存の秘密鍵及び公開鍵のファイルの置き換えを許可する。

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

### -Passphrase

鍵のパスフレーズを指定する。空の文字列を指定すると、パスフレーズのない鍵を作成する。

```yaml
Type: System.String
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

秘密鍵のファイルのパスを指定する。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- KeyPath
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

### -Type

SSHキーの種類として、ecdsa又はrsaを指定する。既定値はecdsaである。rsaは、ECDSA P-384に対応していないサーバーに限って使用する。

```yaml
Type: System.String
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

## OUTPUTS

### System.IO.FileInfo

## NOTES

## RELATED LINKS

- [NIST Cryptographic Algorithm Transitions](https://csrc.nist.gov/projects/crypto-transitions/timelines)
- [OpenSSH Release Notes](https://www.openssh.org/releasenotes.html)
