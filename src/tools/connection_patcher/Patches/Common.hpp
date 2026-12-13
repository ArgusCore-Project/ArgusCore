/*
 * Copyright (C) 2012-2014 Arctium Emulation <http://arctium.org>
 * Copyright (C) 2008-2018 TrinityCore <https://www.trinitycore.org/>
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <http://www.gnu.org/licenses/>.
 */

#ifndef CONNECTION_PATCHER_PATCHES_COMMON_HPP
#define CONNECTION_PATCHER_PATCHES_COMMON_HPP

#include <vector>

namespace Connection_Patcher
{
    namespace Patches
    {
        struct Common
        {
            static std::vector<unsigned char> Portal() { return { 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00 }; }
            static std::vector<unsigned char> Modulus()
            {
                return
                {
                    0x5F, 0xD6, 0x80, 0x0B, 0xA7, 0xFF, 0x01, 0x40, 0xC7, 0xBC, 0x8E, 0xF5, 0x6B, 0x27, 0xB0, 0xBF,
                    0xF0, 0x1D, 0x1B, 0xFE, 0xDD, 0x0B, 0x1F, 0x3D, 0xB6, 0x6F, 0x1A, 0x48, 0x0D, 0xFB, 0x51, 0x08,
                    0x65, 0x58, 0x4F, 0xDB, 0x5C, 0x6E, 0xCF, 0x64, 0xCB, 0xC1, 0x6B, 0x2E, 0xB8, 0x0F, 0x5D, 0x08,
                    0x5D, 0x89, 0x06, 0xA9, 0x77, 0x8B, 0x9E, 0xAA, 0x04, 0xB0, 0x83, 0x10, 0xE2, 0x15, 0x4D, 0x08,
                    0x77, 0xD4, 0x7A, 0x0E, 0x5A, 0xB0, 0xBB, 0x00, 0x61, 0xD7, 0xA6, 0x75, 0xDF, 0x06, 0x64, 0x88,
                    0xBB, 0xB9, 0xCA, 0xB0, 0x18, 0x8B, 0x54, 0x13, 0xE2, 0xCB, 0x33, 0xDF, 0x17, 0xD8, 0xDA, 0xA9,
                    0xA5, 0x60, 0xA3, 0x1F, 0x4E, 0x27, 0x05, 0x98, 0x6F, 0xAA, 0xEE, 0x14, 0x3B, 0xF3, 0x97, 0xA8,
                    0x12, 0x02, 0x94, 0x0D, 0x84, 0xDC, 0x0E, 0xF1, 0x76, 0x23, 0x95, 0x36, 0x13, 0xF9, 0xA9, 0xC5,
                    0x48, 0xDB, 0xDA, 0x86, 0xBE, 0x29, 0x22, 0x54, 0x44, 0x9D, 0x9F, 0x80, 0x7B, 0x07, 0x80, 0x30,
                    0xEA, 0xD2, 0x83, 0xCC, 0xCE, 0x37, 0xD1, 0xD1, 0xCF, 0x85, 0xBE, 0x91, 0x25, 0xCE, 0xC0, 0xCC,
                    0x55, 0xC8, 0xC0, 0xFB, 0x38, 0xC5, 0x49, 0x03, 0x6A, 0x02, 0xA9, 0x9F, 0x9F, 0x86, 0xFB, 0xC7,
                    0xCB, 0xC6, 0xA5, 0x82, 0xA2, 0x30, 0xC2, 0xAC, 0xE6, 0x98, 0xDA, 0x83, 0x64, 0x43, 0x7F, 0x0D,
                    0x13, 0x18, 0xEB, 0x90, 0x53, 0x5B, 0x37, 0x6B, 0xE6, 0x0D, 0x80, 0x1E, 0xEF, 0xED, 0xC7, 0xB8,
                    0x68, 0x9B, 0x4C, 0x09, 0x7B, 0x60, 0xB2, 0x57, 0xD8, 0x59, 0x8D, 0x7F, 0xEA, 0xCD, 0xEB, 0xC4,
                    0x60, 0x9F, 0x45, 0x7A, 0xA9, 0x26, 0x8A, 0x2F, 0x85, 0x0C, 0xF2, 0x19, 0xC6, 0x53, 0x92, 0xF7,
                    0xF0, 0xB8, 0x32, 0xCB, 0x5B, 0x66, 0xCE, 0x51, 0x54, 0xB4, 0xC3, 0xD3, 0xD4, 0xDC, 0xB3, 0xEE
                };
            }
            static std::string VersionsFile() { return "argus735.github.io/%s/%s/build/versi"; };
            static std::vector<unsigned char> CertBundleUrl() { return { 'h', 't', 't', 'p', 's', ':', '/', '/', 'a', 'r', 'g', 'u', 's', '7', '3', '5', '.', 'g', 'i', 't', 'h', 'u', 'b', '.', 'i', 'o', '/', 'B', 'n', 'e', 't', '/', 'z', 'x', 'x', 'x', 'x', 'x', 'x', 'x', 'x', '/', 'c', 'l', 'i', 'e', 'n', 't', '/', 'b', 'g', 's', '-', 'k', 'e', 'y', '-', 'f', 'i', 'n', 'g', 'e', 'r', 'p', 'r', 'i', 'n', 't' }; }
            static std::string CertificateBundle()
            {
                return
R"({
    "Created": 1796063699,
    "Certificates": [
        { "Uri": "*.*", "ShaHashPublicKeyInfo": "77F43530BBE96EB021FF44BBEDF229D1389B6021F551DE70A657D1BFD87BAD54" }
    ],
    "PublicKeys": [
        { "Uri": "*.*", "ShaHashPublicKeyInfo": "77F43530BBE96EB021FF44BBEDF229D1389B6021F551DE70A657D1BFD87BAD54" }
    ],
    "SigningCertificates": [
        { "RawData": "-----BEGIN CERTIFICATE-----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-----END CERTIFICATE-----" }
    ]
})";
            }
            static std::string CertificatePrivateKey()
            {
                return
R"(-----BEGIN RSA PRIVATE KEY-----
MIIEogIBAAKCAQEAwCki+C/8sPIqtNG9f9YvyUKCWEaTyvU+pIQTmnvluY3nRJdf
dCOIb+YCDZfiDddWV/yb86zRZVvZSwtaY+WgU7HS82usFkZ1LBQeajQzspYWM59M
wzceCuEXMKyVTLY5zwsOmCBcb9VCQhvJZIIBw8pDstklUs34a8pOjYcgrwl81Pf4
szvlhG/3B+d1euvsBBmgahFC3VJBPVrH8j70qTmLjWnoCFppFIuYvl1/KSyDoZvG
KIOUYBqQOl8uALaQc9b75oo/uLvvG70P8KwEljrN1XhLl3726//mG7cCmPxjtjKI
8Q18FfFg5xGXdUdxpklwrxCLcS1jBXfkHgesuwIDAQABAoIBAB4MULOOjWz98T+l
LIS48W//PnKfVqz9/HWtUYNurFV/oxJOuVZn2AXnaZrGjUqsyYuorJpGA9hdrHTX
qaLFXXS48cuuopI5IklqO/dPgmYCoiYgWtiL3d7Fo+KwmggM1q1RhU60gL/cEShV
QAC/c5cyIbPt0LBKFPaGBBKNdsbn53iC/CuSRRrRnJObYIOVMA7DVsX3Q0sMEDvS
PEMlfd8rBjlUd5QRLBtwjfIxR973qtkBxnIK51zPcZVj+px0pAA4Tlc22AN0jbWN
N8zaLXlEziEpiSYoHvcuDwEbOkS+m68S5Vxmbuuj9OWHbGndJRnr5HvhsamWr429
/b9O0cECgYEA5zBQgrmZgu8czlMMQmj+by7k76OsZS8aJw1/sbRwuFGxLgWD7Myt
mj0esso5274/eWPcj8+zMw+a561fg733R9SddFZpscZHsea802u9myYnGcrSwFnv
MWuHM4PT3nx993zcl0X7+FhkRoCFubZpTo9bf+Utcoe8QJYGu0q3aKUCgYEA1MiQ
j8qCl9CCvKkRDezQa1kElvZn1QeQwEKUVw5mF3RJrfWLoRcVuL5UFT9/6if9YcGH
RQo93AaWFL7SGcND9/amFKotXSC0KPhgBxv2v0jZw3r3nzuIDKnp2shkwWOdyZvk
6+Pt3AUF/sj2InWvmWujcEtucyjIozlYfdOZYd8CgYAqAblfR2IBTHkrdCOSHYm9
ogOvF0pHyFs0JVvCakrg8tcCybXC3R3eHKTrT5tbtiHKaL620sJ40KkQ14u3YFkC
EDvb26ewyZpVVNuSfs0g17nbEeNhV/YCQMt8LMPedTheM63RPsIdydHOjaO+rspL
n/i8MGQln0wxYBExDs5skQKBgGJGxCX1dX2iy09RktPopZZ/BdSnt+s3VE7IMXVH
7DU2+3TCLRxY6ipqlbE+o9jFYY0N8mkbwthlnlm0jJtjiXf0Tl7K/qq9mRg3JzsB
WmScxB86IzZDK6IVtDHdTlPXq5/bRc8BdfGhzFQSA0SFMHZetZz+6eN8WbaxnMJ4
waXnAoGABwSPiY4KKZjlVVcwm9slvW4DKcq56kcP7X5OKLiSAgiYpf8DIjONdD9m
g12AeUcnKhWpad2oVdA/TJTlJrcVNX8z/79fOaGcPY7Cvt6OX/J45hwygsskOB+Z
KIusV6eL8b5FtRYyDKYH3CnRfxGX+332syqezjLfAHfvSHyzCoo=
-----END RSA PRIVATE KEY-----
)";
            }
        };
    }
}

#endif
