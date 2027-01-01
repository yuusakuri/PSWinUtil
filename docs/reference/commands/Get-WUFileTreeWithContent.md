---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: en-US
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUFileTreeWithContent
---

# Get-WUFileTreeWithContent

## SYNOPSIS

Lists a file tree and reads UTF-8 text content for each file.

## SYNTAX

### Path (Default)

```
Get-WUFileTreeWithContent [[-Path] <string[]>] [-MinDepth <int>] [-MaxDepth <int>] [-AsXml]
 [<CommonParameters>]
```

### LiteralPath

```
Get-WUFileTreeWithContent [-LiteralPath] <string[]> [-MinDepth <int>] [-MaxDepth <int>] [-AsXml]
 [<CommonParameters>]
```

## DESCRIPTION

Gets files and directories from one or more paths. Path permits wildcards, while LiteralPath uses exact paths. Directory children are read recursively. By default, each item is returned as a PSWinUtil.FileTreeContent object. Text files are read with strict UTF-8 decoding. A file that is not valid UTF-8 or contains a null character is returned with a null Content value.

When AsXml is specified, the command writes a documents start element, one escaped document element for each item, and a documents end element. Each XML fragment is a separate pipeline value. A directory symbolic link or junction is returned but is not traversed.

## EXAMPLES

### Example 1

```powershell
Get-WUFileTreeWithContent
```

Gets the items under the current location.

### Example 2

```powershell
Get-WUFileTreeWithContent -LiteralPath 'C:\MyProject\src' -MaxDepth 3
```

Gets objects for items from depth 1 through depth 3.

### Example 3

```powershell
Get-WUFileTreeWithContent -LiteralPath 'C:\MyProject\src' -MinDepth 0 -MaxDepth 3 -AsXml
```

Gets the input directory and its descendants as XML fragments.

### Example 4

```powershell
Get-WUFileTreeWithContent -Path 'C:\MyProject\src\*.ps1'
```

Gets each PowerShell script selected by the wildcard path.

## PARAMETERS

### -AsXml

Writes escaped XML fragments instead of PSWinUtil.FileTreeContent objects.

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

Specifies one or more literal file system paths. Wildcards are not supported.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- PSPath
- LP
ParameterSets:
- Name: LiteralPath
  Position: 0
  IsRequired: true
  ValueFromPipeline: true
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -MaxDepth

Specifies the maximum directory depth to return. A value of 0 applies no maximum depth. The default value is 2147483647, which is effectively unlimited. This parameter does not exclude a directly specified file.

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

### -MinDepth

Specifies the minimum directory depth to return. The input directory is depth 0 and its direct children are depth 1. The default value is 1. This parameter does not exclude a directly specified file.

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

### -Path

Specifies one or more file system paths. Wildcards are supported. The default value is the current location.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: true
Aliases: []
ParameterSets:
- Name: Path
  Position: 0
  IsRequired: false
  ValueFromPipeline: true
  ValueFromPipelineByPropertyName: true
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

### System.String

## OUTPUTS

### PSWinUtil.FileTreeContent

### System.String

## NOTES

## RELATED LINKS
