<?php

use TwigCsFixer\Config\Config;
use TwigCsFixer\File\Finder;
use TwigCsFixer\Rules\File\FileNameRule;
use TwigCsFixer\Rules\Literal\HashQuoteRule;
use TwigCsFixer\Rules\Punctuation\PunctuationSpacingRule;
use TwigCsFixer\Ruleset\Ruleset;
use TwigCsFixer\Standard\Symfony;

$finder = (new Finder())
    ->in('templates')
;

$ruleset = (new Ruleset())
    ->addStandard(new Symfony())
    ->overrideRule(new PunctuationSpacingRule(
        ['}' => 1],
        ['{' => 1],
    ))
    ->removeRule(FileNameRule::class)
    ->addRule(new HashQuoteRule())
;

return (new Config())
    ->setFinder($finder)
    ->setRuleset($ruleset)
    ->allowNonFixableRules(true)
    // ->setCacheFile(null) # disable cache
;
