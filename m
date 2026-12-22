Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A9A606A689
	for <linux-mediatek@archiver.kernel.org>; Tue, 22 Dec 2026 16:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2OR2sF20;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cJzenT6h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6GUsfnVIxEqQw23Lj5l0PQ3pYvS3AeehhufcOmOWL74=; b=2OR2sF20GWqmsS
	ky8bhFD/vt/KlmXN682IRz+TSN3KC/bpbm6fOPJp3PEs3SyaSNjbz1F+J3ObVtI1eCpHlCT9RZ4Lu
	5IzSf+e3J7jnE/PJM+ESSqlkJQrU/lNsx5vKg0c032MgHwbuRPKshx9RbK/K4+yyK9op9MxxawBHg
	fzoi/ncXLpkjIDNcenv+h1u2YRe74haPzeg8o5+dEnBTMh2hds/BxJYLQIUOfR7Y/zYalidhXEYMQ
	A0bZm3lZ5rshKHMQFfX4oTS1vi0/tnumYAwE+JocKQ3nRaPP5jDcCFZ6+DrTsdInKGoFF117XGg+0
	8TEghfV96swT11nlW7aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2ZM-0000000B1gQ-1MWA;
	Tue, 22 Dec 2026 16:18:32 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2ZE-0000000B1ao-1sir
	for linux-mediatek@lists.infradead.org;
	Tue, 22 Dec 2026 16:18:27 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so307121f8f.2
        for <linux-mediatek@lists.infradead.org>; Tue, 22 Dec 2026 08:18:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956303; x=1798561103; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6GUsfnVIxEqQw23Lj5l0PQ3pYvS3AeehhufcOmOWL74=;
        b=cJzenT6hhSjthGEIAfYx+uH+6ElFNLNzH4vhPgIoS0/n/ehLvjCMjUGTpnxYeDhCye
         j+hixd9QRZJk+fUO47Jp1ip9nMEHPgdzkdUFxRDTL3Ug370Iehx3rmTnULcJPN6mUyOm
         ZPooxQ40gnhBSGxeU8wzH9lQATMvtZfmFmPcyZi6Fr2RQdrIA1spUeA7Fs0zr7NqOj2Q
         p+Kk7XmnSeqfrV6YjBHlcJeJN0bFxu0IBzouxAh1mR1cNC+1sIildKae4wBSXNlZ84zW
         +4eqpveyZ+1fcDUpiNlS/2hOf1mlti06BcajsCn/61rI6zMbOtLQbZSQUZ2jEfjpVemT
         PlzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956303; x=1798561103;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6GUsfnVIxEqQw23Lj5l0PQ3pYvS3AeehhufcOmOWL74=;
        b=fGX9UDWNz40wUgJlD/kISL1ZFcxxlXwszocvF8yN2gaN3FaPUJg7lYYji6gUxOK8Ck
         Ae9IxPA6k7jSQDFPRF+URKmXpr5X+E0oO8bkBABxKIU4w6FgUMLpJSpdCljJBbO/q92r
         quL62fhBKc2k0x4IOiymQ2zqYD+BTfEURifOXfswVpMAuL7/vx25OVLz/G/JIfqqVubE
         JygnnGFH7C0pq6yDSekiOfr7Nk5rwgKkykratCIh3yNW/0cqee+Itza8egktYiBXZKKV
         WvqNfbdk6FsIQ8omTVkiD2+QmUfA8FZvD4Iw3Z3/tBAv72627ZuwlfwzbcGuSpDXoINw
         3RZg==
X-Forwarded-Encrypted: i=1; AL+hErFbMxdfrvmTR901MZjszvBPcIOnwz9fmhlLG/lol0mtbtocduhDineGq96cB05yWBW82OcNqrgl3kW8+/nuGQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFx6/x++A9kvFDkk0pxcJkS4PGX4mFU5r342IjuMx6eTRXzPULp
	MNKfFzFXAFHrZNAmytvl3S7rHR81qYz/8PODs3qaBwmesi5SKqs700CI
X-Gm-Gg: AZFdTZf7ctDDQt1dLEHl8BSDZQdyss0v5MGjFAQVCe7x0F8i5hq4pBjWIEG9ujjR82l
	HgjLCKXnTx6V6pFk2pPKM6VUyhPuhV7BqChw0ftH8D2eHFly26IpSvIn+YHK1+E6WkLHZMrt1Es
	eEP+wc1Ls1eOAvp6/qGWDw4AsQ6pkjGWS1jxUaHlcy0OPTwRgXBzp/PaAlnBlJkHaIMJAQKNlXp
	M7nV6iBU3UCvhtGhj94KupnsVwSc0xEUYYyh5C4us26/LBE6JevU7tvW6Uj6cSrS6zf9s9I+Jao
	CwG7sz4K5dYsTdhSZe3IpyzUGuDvrnx+MvbuQoZDDX+Tz5V9YWeFwKE13S72ac2bqzhKCmR2MmC
	KVmFUIuKODfuPM17cq02O7//l16WDv09/TOxoo4Eg6DqSeDp+cRafg9SqX2CCX8eoGXEusBzeo3
	YCM6khhDkHvIY5Bg5V1yODmAktLSi5ZiTNoHg/1DpxFC4TlQRq6Ju1Q+u8e/0l9O0uAdOgwMRbU
	NwWw1DDr11WTSVRe6Rn0Dan6DN8v9CN3x8+MO8SMQ8+xo3aE57h4q2e6ofVi0VyUgdZotwHvSvZ
	RSIP1kth8YGd159nlBJImP3t8XrnFo7tqAdQe77IxKBPNMOHS1TG5j+pi6ZGDRt4hvCR/xxjikd
	ummZQdnqhGzVc0PfITKmmbgUu
X-Received: by 2002:a05:6000:454f:b0:4ce:31be:15d with SMTP id ffacd0b85a97d-4effe7c2ff9mr3487546f8f.11.1797956302740;
        Tue, 22 Dec 2026 08:18:22 -0800 (PST)
Received: from Ansuel-XPS24.localdomain ([109.52.225.136])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4eedde09e1asm20807395f8f.5.2026.12.22.08.18.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:18:22 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Tue, 22 Dec 2026 17:17:58 +0100
Subject: [PATCH net-next v27 02/15] net: phylink: keep and use MAC
 supported_interfaces in phylink struct
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-phylink-generic-pcs-v27-2-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
In-Reply-To: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
To: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Christian Marangi <ansuelsmth@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4584; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=+LJ+IaX64SC9D6muxcu3ivTzWlJ9OwJ0w/6OFGd5MsY=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrKqK/CUJTRgrnC61Zc+P4WJkxRlgJJ1N42EV+z
 6mjApyY/OiJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCayqivwAKCRCsAB0Jrb/q
 14IIB/49CrYgB18An94b6a6OK7fZldJdqUXwOvD8PDfB61cekIYAUlFd5mV4XA8qEluzfGqk/Qi
 vBx9U3CkqkvjI5uRQCAukBlfO7Jgz4CBd1sQVtMgjm9pmAU4IC0VocYz90zXoasOPxDJ4CPKq4j
 vX6g/xHWex/dZcbNUX/cDH5fM7lKZGW7D4n5HaOw+XtNNZ7m2qDMFbcAvECdq2VaAB3N7NRO+bb
 zx2tRgA3bx+LaWbiazuiLX1GvaI1Y9HI6EuQh0R4HNMuRthULigNuNgivgv40qfIAZTBi8YOHhB
 qJJJtAPi0jBz+CkqfhVignacw69b48alk7/MOxgnjlnOFBMP
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_081825_930710_8471BF0F 
X-CRM114-Status: GOOD (  17.44  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add in phylink struct a copy of supported_interfaces from phylink_config
and make use of that instead of relying on phylink_config value.

This in preparation for support of PCS handling internally to phylink
where a PCS can be removed or added after the phylink is created and we
need both a reference of the supported_interfaces value from
phylink_config and an internal value that can be updated with the new
PCS info.

Tested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phylink.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index cd23743c71b3..1649b6491099 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -66,6 +66,12 @@ struct phylink {
 	/* The link configuration settings */
 	struct phylink_link_state link_config;
 
+	/*
+	 * What interface are supported by the current link.
+	 * Can change on removal or addition of new PCS.
+	 */
+	DECLARE_PHY_INTERFACE_MASK(supported_interfaces);
+
 	/* The current settings */
 	phy_interface_t cur_interface;
 
@@ -636,7 +642,7 @@ static int phylink_validate_mask(struct phylink *pl, struct phy_device *phy,
 static int phylink_validate(struct phylink *pl, unsigned long *supported,
 			    struct phylink_link_state *state)
 {
-	const unsigned long *interfaces = pl->config->supported_interfaces;
+	const unsigned long *interfaces = pl->supported_interfaces;
 
 	if (state->interface == PHY_INTERFACE_MODE_NA)
 		return phylink_validate_mask(pl, NULL, supported, state,
@@ -1826,7 +1832,7 @@ static int phylink_create_sfp_cage_port(struct phylink *pl)
 	port->is_mii = true;
 	port->active = true;
 
-	phy_interface_and(port->interfaces, pl->config->supported_interfaces,
+	phy_interface_and(port->interfaces, pl->supported_interfaces,
 			  phylink_sfp_interfaces);
 	phy_port_update_supported(port);
 
@@ -2130,6 +2136,9 @@ struct phylink *phylink_create(struct phylink_config *config,
 	__set_bit(PHYLINK_DISABLE_STOPPED, &pl->phylink_disable_state);
 	timer_setup(&pl->link_poll, phylink_fixed_poll, 0);
 
+	phy_interface_copy(pl->supported_interfaces,
+			   pl->config->supported_interfaces);
+
 	linkmode_fill(pl->supported);
 	linkmode_copy(pl->link_config.advertising, pl->supported);
 	phylink_validate(pl, pl->supported, &pl->link_config);
@@ -2261,7 +2270,7 @@ static int phylink_validate_phy(struct phylink *pl, struct phy_device *phy,
 		 * those which the host supports.
 		 */
 		phy_interface_and(interfaces, phy->possible_interfaces,
-				  pl->config->supported_interfaces);
+				  pl->supported_interfaces);
 
 		if (phy_interface_empty(interfaces)) {
 			phylink_err(pl, "PHY has no common interfaces\n");
@@ -3094,12 +3103,12 @@ static phy_interface_t phylink_sfp_select_interface(struct phylink *pl,
 		return interface;
 	}
 
-	if (!test_bit(interface, pl->config->supported_interfaces)) {
+	if (!test_bit(interface, pl->supported_interfaces)) {
 		phylink_err(pl,
 			    "selection of interface failed, SFP selected %s (%u) but MAC supports %*pbl\n",
 			    phy_modes(interface), interface,
 			    (int)PHY_INTERFACE_MODE_MAX,
-			    pl->config->supported_interfaces);
+			    pl->supported_interfaces);
 		return PHY_INTERFACE_MODE_NA;
 	}
 
@@ -3978,14 +3987,14 @@ static int phylink_sfp_config_optical(struct phylink *pl)
 
 	phylink_dbg(pl, "optical SFP: interfaces=[mac=%*pbl, sfp=%*pbl]\n",
 		    (int)PHY_INTERFACE_MODE_MAX,
-		    pl->config->supported_interfaces,
+		    pl->supported_interfaces,
 		    (int)PHY_INTERFACE_MODE_MAX,
 		    pl->sfp_interfaces);
 
 	/* Find the union of the supported interfaces by the PCS/MAC and
 	 * the SFP module.
 	 */
-	phy_interface_and(pl->sfp_interfaces, pl->config->supported_interfaces,
+	phy_interface_and(pl->sfp_interfaces, pl->supported_interfaces,
 			  pl->sfp_interfaces);
 	if (phy_interface_empty(pl->sfp_interfaces)) {
 		phylink_err(pl, "unsupported SFP module: no common interface modes\n");
@@ -4223,7 +4232,7 @@ static int phylink_sfp_connect_phy(void *upstream, struct phy_device *phy)
 
 	/* Set the PHY's host supported interfaces */
 	phy_interface_and(phy->host_interfaces, phylink_sfp_interfaces,
-			  pl->config->supported_interfaces);
+			  pl->supported_interfaces);
 
 	phy_set_upstream_port(phy, pl->sfp_cage_port);
 

-- 
2.55.0


