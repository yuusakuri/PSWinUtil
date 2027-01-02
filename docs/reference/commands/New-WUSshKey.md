---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: https://csrc.nist.gov/projects/crypto-transitions/timelines
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: New-WUSshKey
---

# New-WUSshKey

## SYNOPSIS

Creates an SSH key with Windows OpenSSH.

## SYNTAX

### __AllParameterSets

```
New-WUSshKey [-Path] <string> [-Type <string>] [-Bits <int>] [-Comment <string>]
 [-Passphrase <string>] [-Force] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

Runs ssh-keygen.exe to create a private and public key. OpenSSH Client is not installed automatically. Existing key files require Force and are removed only after ShouldProcess approves the operation.

Ed25519, ECDSA P-256, and DSA keys cannot be created: NIST deprecates Ed25519 and P-256 and disallows them for new signatures from 2028, and OpenSSH 10.0 removed DSA. ECDSA P-384, ECDSA P-521, and RSA are for the transition to post-quantum cryptography. NIST deprecates them from 2029 and plans to disallow them for new signatures from 2033. Replace these keys with ML-DSA keys by the end of 2028. OpenSSH supports the composite key type ssh-mldsa87-p384 from version 10.7. The dates are in the NIST transition timelines, and the key types are in the OpenSSH release notes.

## EXAMPLES

### Example 1

```powershell
New-WUSshKey -Path "$env:USERPROFILE\.ssh\id_ecdsa"
```

Creates an ECDSA P-384 key and returns the private key file.

### Example 2

```powershell
New-WUSshKey -Path '.\id_rsa' -Type rsa -Bits 4096 -WhatIf
```

Shows the key generation operation without creating files.

### Example 3

```powershell
New-WUSshKey -Path '.\existing-key'
```

Reports an error when existing-key or existing-key.pub already exists and Force is not specified.

## PARAMETERS

### -Bits

Specifies the key size in bits. An ECDSA key accepts 384 or 521, and the default is 384. An RSA key accepts 3072 or more, and the default is 3072.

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

Specifies the public key comment.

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

Prompts you for confirmation before running the cmdlet.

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

Allows existing private and public key files to be replaced.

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

Specifies the key passphrase. An empty string creates a key without a passphrase.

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

Specifies the private key file path.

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

Specifies the SSH key type: ecdsa or rsa. The default value is ecdsa. Use rsa only for a server that does not support ECDSA P-384.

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

Shows what would happen if the cmdlet runs. The cmdlet is not run.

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

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

### System.IO.FileInfo

## NOTES

## RELATED LINKS

- [NIST Cryptographic Algorithm Transitions](https://csrc.nist.gov/projects/crypto-transitions/timelines)
- [OpenSSH Release Notes](https://www.openssh.org/releasenotes.html)
