<?php
declare(strict_types=1);

namespace Remaki\GoogleAnalyticsBundle\Tests\Unit;

use PHPUnit\Framework\Attributes\DataProvider;
use PHPUnit\Framework\Attributes\Group;
use PHPUnit\Framework\TestCase;
use Remaki\GoogleAnalyticsBundle\DependencyInjection\Configuration;
use Symfony\Component\Config\Definition\Processor;
use Symfony\Component\Config\Definition\Exception\InvalidConfigurationException;
#[Group('structure')]
final class ConfigurationTest extends TestCase
{
   public function testRegionIsGlobalByDefault(): void
   {
       $config = $this->process([]);

       self::assertSame('global', $config['region']);
   }

    /**
     * @param array<string, mixed> $config
     * @return void
     */
    #[DataProvider('validRegions')]
   public function testItAcceptsAValidRegion(array $config, string $expectedRegion): void
   {
       self::assertSame($expectedRegion, $this->process($config)['region']);
   }

    #[DataProvider('invalidRegions')]
    public function testItRejectsAnInvalidRegion(string $region): void
    {
        $this->expectException(InvalidConfigurationException::class);
        $this->expectExceptionMessageIsOrContains('is not allowed for path "google_analytics.region"');

        $this->process(['region' => $region]);
    }


    /** @return iterable<string, array{array<string, mixed>, string}> */
   public static function validRegions(): iterable
   {
       yield 'global by default' => [[], 'global'];
       yield 'eu' => [['region' => 'eu'], 'eu'];
   }

    /** @return iterable<string, array{string}> */
    public static function invalidRegions(): iterable
    {
        yield 'unknown region' => ['mars'];
        yield 'uppercase' => ['EU'];
        yield 'empty string' => [''];
    }

    /**
     * @param array<string, mixed> $config
     * @return array
     */
   private function process(array $config): array
   {
       return new Processor()->processConfiguration(new Configuration(), [$config]);
   }

}