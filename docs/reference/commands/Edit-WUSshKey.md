---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Edit-WUSshKey
---

# Edit-WUSshKey

## SYNOPSIS

Changes an SSH key passphrase or comment.

## SYNTAX

### PassphrasePath (Default)

```
Edit-WUSshKey [-Path] <string> -NewPassphrase <string> -CurrentPassphrase <string> [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

### CommentPath

```
Edit-WUSshKey [-Path] <string> -Comment <string> -CurrentPassphrase <string> [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### CommentLiteralPath

```
Edit-WUSshKey -LiteralPath <string> -Comment <string> -CurrentPassphrase <string> [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

### PassphraseLiteralPath

```
Edit-WUSshKey -LiteralPath <string> -NewPassphrase <string> -CurrentPassphrase <string> [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

Runs ssh-keygen.exe against an existing private key. Passphrase and comment changes use separate parameter sets. OpenSSH Client is not installed automatically.

## EXAMPLES

### Example 1

```powershell
Edit-WUSshKey -Path '.\id_rsa' -CurrentPassphrase 'old value' -NewPassphrase 'new value'
```

Changes the private key passphrase and returns the key file.

### Example 2

```powershell
Edit-WUSshKey -Path '.\id_rsa' -CurrentPassphrase '' -Comment 'new comment' -WhatIf
```

Shows the comment change without running ssh-keygen.exe.

### Example 3

```powershell
Edit-WUSshKey -LiteralPath '.\missing-key' -CurrentPassphrase '' -Comment 'new comment'
```

Reports an error because the private key does not exist.

## PARAMETERS

### -Comment

Specifies the replacement public key comment.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: CommentLiteralPath
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: CommentPath
  Position: Named
  IsRequired: true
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

### -CurrentPassphrase

Specifies the current passphrase. Use an empty string when the key has no passphrase.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -LiteralPath

Specifies the existing private key file path without wildcard interpretation.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- PSPath
- LP
ParameterSets:
- Name: CommentLiteralPath
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: PassphraseLiteralPath
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -NewPassphrase

Specifies the replacement passphrase. An empty string removes the passphrase.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: PassphraseLiteralPath
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: PassphrasePath
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Path

Specifies the existing private key file path. Wildcards are supported when they resolve to exactly one file.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: true
Aliases:
- KeyPath
ParameterSets:
- Name: CommentPath
  Position: 0
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: PassphrasePath
  Position: 0
  IsRequired: true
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
