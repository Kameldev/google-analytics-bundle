<?php
declare(strict_types=1);

namespace Remaki\GoogleAnalyticsBundle\MeasurementProtocol;
enum Region: string
{
    case Worldwide = 'global';
    case EuropeanUnion = 'eu';

    public function endpoint(): string
    {
        return match ($this) {
            self::Worldwide => 'https://www.google-analytics.com/mp/collect',
            self::EuropeanUnion => 'https://region1.google-analytics.com/mp/collect',
        };
    }
}