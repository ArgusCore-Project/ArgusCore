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

#ifndef TRINITYCORE_LOGIN_HTTP_SESSION_H
#define TRINITYCORE_LOGIN_HTTP_SESSION_H

#include "AsyncCallbackProcessor.h"
#include "BaseHttpSocket.h"
#include "DatabaseEnvFwd.h"
#include "Optional.h"
#include "SRP6.h"
#include <ctime>
#include <string>
#include <vector>

namespace Battlenet
{
struct LoginSessionState : public Trinity::Net::Http::SessionState
{
    std::unique_ptr<Trinity::Crypto::SRP::BnetSRP6Base> Srp;

    // A login whose password was right and that still owes its second factor (LoginREST.TwoFactor): the code of the
    // account's authenticator app, or the one sent to its e-mail address
    struct PendingAuthenticator
    {
        uint32 AccountId = 0;
        std::string Login;
        bool EmailCode = false;                 // the code is in battlenet_account_login_codes, not from an app
        std::vector<uint8> Secret;              // TOTP secret, decrypted (authenticator app only)
        std::string LoginTicket;                // the account's ticket when the password was checked, reused while valid
        uint32 LoginTicketExpiry = 0;
        uint32 FailedLogins = 0;
        bool IsBanned = false;
        Optional<std::string> ServerM2;         // SRP server evidence, sent with the ticket
        time_t Expiry = 0;
        uint8 WrongCodes = 0;
    };

    Optional<PendingAuthenticator> Authenticator;
};

class LoginHttpSession : public Trinity::Net::Http::AbstractSocket, public std::enable_shared_from_this<LoginHttpSession>
{
public:
    static constexpr std::string_view SESSION_ID_COOKIE = "JSESSIONID=";

    explicit LoginHttpSession(Trinity::Net::IoContextTcpSocket&& socket);
    ~LoginHttpSession();

    void Start() override;
    bool Update() override;
    boost::asio::ip::address const& GetRemoteIpAddress() const  override { return _socket->GetRemoteIpAddress(); }
    bool IsOpen() const override { return _socket->IsOpen(); }
    void CloseSocket() override { return _socket->CloseSocket(); }

    void SendResponse(Trinity::Net::Http::RequestContext& context) override { return _socket->SendResponse(context); }
    void QueueQuery(QueryCallback&& queryCallback);
    std::string GetClientInfo() const override { return _socket->GetClientInfo(); }
    LoginSessionState* GetSessionState() const override { return static_cast<LoginSessionState*>(_socket->GetSessionState()); }

private:
    std::shared_ptr<Trinity::Net::Http::AbstractSocket> _socket;
    QueryCallbackProcessor _queryProcessor;
};
}

#endif // TRINITYCORE_LOGIN_HTTP_SESSION_H
