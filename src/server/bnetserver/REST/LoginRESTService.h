/*
 * This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

#ifndef TRINITYCORE_LOGIN_REST_SERVICE_H
#define TRINITYCORE_LOGIN_REST_SERVICE_H

#include "HttpService.h"
#include "Login.pb.h"
#include "LoginHttpSession.h"
#include <mutex>
#include <unordered_map>

namespace Battlenet
{
enum class SrpVersion : int8
{
    v1  = 1,
    v2  = 2
};

enum class SrpHashFunction
{
    Sha256  = 0,
    Sha512  = 1
};

enum class BanMode
{
    BAN_IP = 0,
    BAN_ACCOUNT = 1
};

class LoginRESTService : public Trinity::Net::Http::HttpService<LoginHttpSession>
{
public:
    using RequestHandlerResult = Trinity::Net::Http::RequestHandlerResult;
    using HttpRequest = Trinity::Net::Http::Request;
    using HttpResponse = Trinity::Net::Http::Response;
    using HttpRequestContext = Trinity::Net::Http::RequestContext;
    using HttpSessionState = Trinity::Net::Http::SessionState;

    LoginRESTService() : HttpService("login"), _port(0), _firstLocalAddressIndex(0), _loginTicketDuration(0), _twoFactor(true) { }

    static LoginRESTService& Instance();

    bool StartNetwork(Trinity::Asio::IoContext& ioContext, std::string const& bindIp, uint16 port, int32 threadCount = 1) override;

    std::string const& GetHostnameForClient(boost::asio::ip::address const& address) const;
    uint16 GetPort() const { return _port; }
    bool IsProxyProtocolEnabled() const { return _proxyProtocolEnabled; }

    std::shared_ptr<Trinity::Net::Http::SessionState> CreateNewSessionState(boost::asio::ip::address const& address) override;

private:
    static std::string ExtractAuthorization(HttpRequest const& request);

    RequestHandlerResult HandleGetForm(std::shared_ptr<LoginHttpSession> session, HttpRequestContext& context) const;
    static RequestHandlerResult HandleGetGameAccounts(std::shared_ptr<LoginHttpSession> session, HttpRequestContext& context);
    RequestHandlerResult HandleGetPortal(std::shared_ptr<LoginHttpSession> session, HttpRequestContext& context) const;

    RequestHandlerResult HandlePostLogin(std::shared_ptr<LoginHttpSession> session, HttpRequestContext& context) const;
    RequestHandlerResult HandlePostLoginAuthenticator(std::shared_ptr<LoginHttpSession> session, HttpRequestContext& context) const;
    static RequestHandlerResult HandlePostLoginSrpChallenge(std::shared_ptr<LoginHttpSession> session, HttpRequestContext& context);
    RequestHandlerResult HandlePostRefreshLoginTicket(std::shared_ptr<LoginHttpSession> session, HttpRequestContext& context) const;

    static std::unique_ptr<Trinity::Crypto::SRP::BnetSRP6Base> CreateSrpImplementation(SrpVersion version, SrpHashFunction hashFunction,
        std::string const& username, Trinity::Crypto::SRP::Salt const& salt, Trinity::Crypto::SRP::Verifier const& verifier);

    void MigrateLegacyPasswordHashes() const;

    static uint32 RecordWrongCredentials(std::string const& ipAddress, std::string const& login, uint32 accountId, uint32 failedLogins, bool isBanned);
    static void SendLoginTicket(std::shared_ptr<LoginHttpSession> const& session, HttpRequestContext& context, std::string const& loginTicket,
        Optional<std::string> const& serverM2);

    // Second-factor step of the login (authenticator app or e-mail code), LoginREST.TwoFactor
    static Optional<std::vector<uint8>> DecryptTotpSecret(std::vector<uint8> secret);
    bool CheckAuthenticatorCode(uint32 accountId, std::vector<uint8> const& secret, std::string_view code) const;
    void FinishCodeCheck(std::shared_ptr<LoginHttpSession> const& session, HttpRequestContext& context, bool codeCorrect) const;
    std::string GetAuthenticatorStep(LoginHttpSession const& session, std::string_view errorCode, std::string_view errorMessage) const;
    bool IsCodeCheckLocked(uint32 accountId) const;
    void RecordWrongCode(uint32 accountId) const;

    JSON::Login::FormInputs _formInputs;
    std::string _bindIP;
    uint16 _port;
    std::string _externalHostname;
    std::string _localHostname;
    std::vector<boost::asio::ip::address> _addresses;
    std::size_t _firstLocalAddressIndex; // index inside _addresses where the first local address can be found
    uint32 _loginTicketDuration;
    bool _twoFactor;                                        // LoginREST.TwoFactor
    mutable std::mutex _totpStepsLock;
    mutable std::unordered_map<uint32, int64> _lastTotpStep;   // per Battle.net account: a code is accepted only once
    struct WrongCodes { uint8 Count = 0; time_t Since = 0; time_t LockedUntil = 0; };
    mutable std::unordered_map<uint32, WrongCodes> _wrongCodes;  // per Battle.net account, across logins; same lock
    bool _proxyProtocolEnabled = false;
};
}

#define sLoginService Battlenet::LoginRESTService::Instance()

#endif // TRINITYCORE_LOGIN_REST_SERVICE_H
