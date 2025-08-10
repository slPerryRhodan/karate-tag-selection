Feature: feature with tagged examples

  Scenario Outline: Callable scenario outline
    * def exampleValue = '<val>'
    * print 'exampleValue: ' + exampleValue

    @first
    Examples:
      | val                 |
      | first example |

    @second
    Examples:
      | val                |
      | second example |
