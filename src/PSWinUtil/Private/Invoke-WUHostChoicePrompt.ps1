function Invoke-WUHostChoicePrompt {
    [CmdletBinding()]
    [OutputType([int])]
    param(
        [string]$Caption,

        [string]$Message,

        [System.Management.Automation.Host.ChoiceDescription[]]$Choice,

        [int]$DefaultChoice
    )

    $Host.UI.PromptForChoice($Caption, $Message, $Choice, $DefaultChoice)
}
