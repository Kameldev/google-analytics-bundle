<?php
declare(strict_types=1);

namespace Remaki\GoogleAnalyticsBundle\DependencyInjection;

use Remaki\GoogleAnalyticsBundle\MeasurementProtocol\Region;
use Symfony\Component\Config\Definition\Builder\TreeBuilder;
use Symfony\Component\Config\Definition\ConfigurationInterface;

final class Configuration implements ConfigurationInterface
{

    public function getConfigTreeBuilder(): TreeBuilder
    {
        $treeBuilder = new TreeBuilder('google_analytics');
        $treeBuilder->getRootNode()
            ->children()
                ->enumNode('region')
                    ->info('Serveur de collecte : « global » ou « eu ».')
                    ->values(array_column(Region::cases(), 'value'))
                    ->defaultValue(Region::Worldwide->value)
                ->end()
        ->end();

        return $treeBuilder;
    }
}