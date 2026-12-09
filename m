Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE41460A2607
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 19:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bC2rKzLj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=qXDwUPsm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p437nV9H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yn2pVnA/NvZ9ljBjwQ5M8fVJmI+hMQJMC1Twut9cGwE=; b=bC2rKzLjcJbbxD
	e8cwKo3aoGGaUtjfisfI1MhGwM/xcD6YlR9jTK4i7jhELRWa67iO63UCDBB0SX9DrjWvJHqT+l/1L
	gHFhDBQZod0BC8ahys/FMtINDLewaRskAxVergih8tivcDTCBrpHuMFxkF+sE1q9Uk2jYjfl1KSXm
	DuaWY7NGWqPsCY/+wysYxY0fE4iAdLwBKiDS/zFPjzYz0cRK69PPrCQl05DKFeOGv7e0bq1J3VgEs
	EPuUEwtiy2I2Z8N9k7sY1VpIjSjch02WvHDN+KbFvOEcPGTmMdlY6MwohtM34Jmixs/9UZKLMx9in
	La7XdkTwKV1MMENjeqjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNJm-0000000D6xc-1kdl;
	Wed, 09 Dec 2026 19:27:10 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNJg-0000000D6qj-22H3
	for linux-mediatek@bombadil.infradead.org;
	Wed, 09 Dec 2026 19:27:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:
	Content-Type:Content-ID:Content-Description;
	bh=yn2pVnA/NvZ9ljBjwQ5M8fVJmI+hMQJMC1Twut9cGwE=; b=qXDwUPsm0MJNwmqN4FCRc2FQhu
	QwF03Bt0lqtu5ugDX6M6GU9qnc+ePe1KazwQ7VYtOvZtT9OMl84P2RSyc+tcfm2ixABFlEaQgfbzs
	qYKwTz7PKvV3zhqoDRutqx1WTyS6bijhp3FnosOVUPDDLm4rKV5OhK37G7HJ6P/y0ObNZfgrTkp1B
	f8VEWkGgWB+98xvLzwHXunof2AINntqIpuLmsQc4ZWBIi5KUoY/0PKPmf8v/Bv3bxH+baeOXt2Gm4
	bBy76FNys5r4C0r/ppIsIeDBnYS9mp8Z5zstu9BuAfEk61cwYhZGhT5gHnGFi6Sa4eY2V39kd53MU
	BuMbeVjw==;
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNJc-0000000126j-34vA
	for linux-mediatek@lists.infradead.org;
	Wed, 09 Dec 2026 19:27:02 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-49412eb1474so928531f8f.3
        for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 11:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844419; x=1797449219; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yn2pVnA/NvZ9ljBjwQ5M8fVJmI+hMQJMC1Twut9cGwE=;
        b=p437nV9H7DxNx9dPBupSZhxOibsBJGO9Rf/vdbc9QJUT20eWXOxLMBZX7Y9uT0kJkR
         fQ12j8XPg/vZuujtNjPa+dnTEj2KNq2KU7aMIumuBMCdhXi7eKw/WyEnkAiDtKEMLPYT
         18L7Wek8/r2XDVRQYe5U2PMQBnrDckAFTrSwatdg88eprMzBh4jTFBNJ/gOW4KQzoYGI
         xHKQ9Llo+RGfeLKk3BnbTOqqQ56opavzbOF1mrrE90ahATQyFL+G62EfGD7089CM8tdl
         9tWlFbd2cXT+50a6ngs9DFcPjYpuVy5bYdKanwMh2se9w2UhbgNS3vU+acEeft+ENvmU
         4J7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844419; x=1797449219;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yn2pVnA/NvZ9ljBjwQ5M8fVJmI+hMQJMC1Twut9cGwE=;
        b=XLvxtBDLdNJVzpFl3ORLqKEAsv1XGSq64IR8O3FoiCsRj7FEBUSZerI/CCncGrCkRW
         oV97C4Q7bPZf3P0Awa7c3W7KyS5ieE84AbQlBAsvLbjJmDMO5nU6Tub6ZP7yamQWAH/1
         6UvzFn2j+3GtpFO7777Kow1Dvxb3z8JF1B3AkOT5CE11zT6iYs98LNEgdqOL0oVdT+eO
         ybHmi1wksQQgGbDnUZD2NtiQcUllfo4urxiM3XCoxuI/RYg2LAtHgm8d7qNEWXbQCYrg
         DF6uwWLQYli9SSAYMzrvRPXUKP+DBpBa610E1cAVpKeDr7Nfvbz9HDxYiOJq3SJveTwY
         LFUw==
X-Forwarded-Encrypted: i=1; AL+hErHhy3V2bfBLDwbdQI9+SJg5iB24/GjA8yQilIvM8/zK5+eaWMA0rYX0I2RKdupLTxBDzKV/HeMsXpPxspVCCA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFmgzV6OuLCZF+uPgGUmFLUZ6O+oxd7dOJTOcsccQW8TPWti+ld
	X+kKfGCXd8wmYd/GQTq6tpuWpaBHsQvaNX3WBjNdmuYCeCY2Vabt7uha
X-Gm-Gg: AZFdTZdZJyHpxUsmHTcfoy3wNUa1E57wCjEFqz/D/XAWZimFDN1ESzm3L6AvuFXEJJ9
	VyIPtG+mGOPYJD+KxHw1cDuyiHDUq0+aCHLcarchqyvkfw3NrMoDjcawFnxYF4iwxE4ZCYBi6Xf
	skKq2nYjTM1N71n4OF4B9Cevd1XmiFf0zCU8UQwbnG27hKSCXaPyTg3HOMCXQhGKzErLyDWKzoF
	eijNWO3yHFdljrg6PtDc61UiLeH0u+AKrOo9gs2KwBHQBRL6NPbJ/sc4JtIh7J9hTDngaKB88U6
	2ckJ7wu3/eGzpFm0pjSUu8Djx2D3ngf+GriFFmctu276CQsYOE6gqwoofDKQrqoTVUbAqp5Xgmi
	BCp2nFjFD0hm1Lnp0gP6UIH53LUXZ0AYOhZEscoqmWWtiXjjdVp9G31kCCDoAj9EH3chL48v6ZI
	5ncXfLuw4cVUgU2fwQ5yrRT0QdffNqIODs+yKgIBXMkNRfnkV+WwZSkkDcEPKWlnr/pfKm19lTN
	21I68Wzh7V7MQpoEKUsk+l7v2PIYZ9R5tDYRjLycC6KuytEbLpjCtlLueOukU+2aRrcOkWsz6Xq
	LFa0MJtXaTRDIxjZIL95y8keN8Pd8yaTwpfANeEU6LXc/nWGKzCTSid6oBCnshrEZJnzJjBUS5O
	45lUfKirFpP2Mqi7/4WSm1ymeSisAqU0CMR93bFvopqph0F9ffgwpe8Q=
X-Received: by 2002:a05:6000:238a:b0:4d4:24e9:68de with SMTP id ffacd0b85a97d-4e04dec2f72mr6896406f8f.57.1796844419189;
        Wed, 09 Dec 2026 11:26:59 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm8658055f8f.38.2026.12.09.11.26.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:58 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	llvm@lists.linux.dev
Subject: [PATCH net-next v25 02/15] net: phylink: keep and use MAC supported_interfaces in phylink struct
Date: Wed,  9 Dec 2026 20:26:26 +0100
Message-ID: <20261209192644.816952-3-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209192644.816952-1-ansuelsmth@gmail.com>
References: <20261209192644.816952-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_192700_842601_483369EB 
X-CRM114-Status: GOOD (  18.27  )
X-Spam-Score: -0.2 (/)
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
index 479ae87d2daa..d45fad53dc19 100644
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
@@ -1818,7 +1824,7 @@ static int phylink_create_sfp_cage_port(struct phylink *pl)
 	port->is_mii = true;
 	port->active = true;
 
-	phy_interface_and(port->interfaces, pl->config->supported_interfaces,
+	phy_interface_and(port->interfaces, pl->supported_interfaces,
 			  phylink_sfp_interfaces);
 	phy_port_update_supported(port);
 
@@ -2122,6 +2128,9 @@ struct phylink *phylink_create(struct phylink_config *config,
 	__set_bit(PHYLINK_DISABLE_STOPPED, &pl->phylink_disable_state);
 	timer_setup(&pl->link_poll, phylink_fixed_poll, 0);
 
+	phy_interface_copy(pl->supported_interfaces,
+			   pl->config->supported_interfaces);
+
 	linkmode_fill(pl->supported);
 	linkmode_copy(pl->link_config.advertising, pl->supported);
 	phylink_validate(pl, pl->supported, &pl->link_config);
@@ -2253,7 +2262,7 @@ static int phylink_validate_phy(struct phylink *pl, struct phy_device *phy,
 		 * those which the host supports.
 		 */
 		phy_interface_and(interfaces, phy->possible_interfaces,
-				  pl->config->supported_interfaces);
+				  pl->supported_interfaces);
 
 		if (phy_interface_empty(interfaces)) {
 			phylink_err(pl, "PHY has no common interfaces\n");
@@ -3077,12 +3086,12 @@ static phy_interface_t phylink_sfp_select_interface(struct phylink *pl,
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
 
@@ -3961,14 +3970,14 @@ static int phylink_sfp_config_optical(struct phylink *pl)
 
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
@@ -4206,7 +4215,7 @@ static int phylink_sfp_connect_phy(void *upstream, struct phy_device *phy)
 
 	/* Set the PHY's host supported interfaces */
 	phy_interface_and(phy->host_interfaces, phylink_sfp_interfaces,
-			  pl->config->supported_interfaces);
+			  pl->supported_interfaces);
 
 	phy_set_upstream_port(phy, pl->sfp_cage_port);
 
-- 
2.55.0


