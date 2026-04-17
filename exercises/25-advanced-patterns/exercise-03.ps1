# Exercise 03: Dynamic Parameters
# Module 25: Advanced Scripting Patterns

Write-Host "=== Exercise 3: Dynamic Parameters ===" -ForegroundColor Cyan

# Dynamic parameters example (syntax demonstration)
function Get-DynamicParamDemo {
    [CmdletBinding()]
    param()
    
    DynamicParam {
        $attributes = New-Object System.Management.Automation.ParameterAttribute
        $attributes.HelpMessage = "Choose a value"
        
        $attributeCollection = New-Object System.Collections.ObjectModel.Collection[System.Attribute]
        $attributeCollection.Add($attributes)
        
        $dynParam = New-Object System.Management.Automation.RuntimeDefinedParameter(
            "DynamicValue", [string], $attributeCollection
        )
        
        $paramDictionary = New-Object System.Management.Automation.RuntimeDefinedParameterDictionary
        $paramDictionary.Add("DynamicValue", $dynParam)
        $paramDictionary
    }
    
    begin { }
    process { 
        if ($PSBoundParameters.ContainsKey("DynamicValue")) {
            Write-Host "Value: $($PSBoundParameters.DynamicValue)"
        }
    }
    end { }
}

Get-DynamicParamDemo

Write-Host "`nExercise complete!" -ForegroundColor Green