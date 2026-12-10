Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA28F606A6A8
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 14:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JRkZTp+c;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QOpugBdk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+wLEegnbTDbWIWudqnbi1oJtb3bKzBQULaOv2nBJ3cM=; b=JRkZTp+cUP7EXj
	3jiLBt6ASeWVnu4gqoqIUURKP+UgVG0wEAiRmwR4Z4wKlAHeuHz9+2QQQ2XHbX4Kpjbr15J2rpwNH
	cTfhHe7C1rsEjNhGl7Nqf8HBluVrcznyF5tm1yD2S/svy8BAG+pKf4S+WM7VBGiRC1h0ExG391hyg
	27X+iAC34pxUS9YPP9hsRZ95rJ+3EvkuBKCP3ysBlS60b4du6srH6Sq0zZs4sVtTCEPKDrAiP6TmQ
	wTQz0fyp5nQIihkGzbuXfdJ4hJPUsDxqJxMTZh65wM+xIrmpxqBPbrw2JETmJWxmHTqi8APUhtfAC
	77Yei6Htn34QbHM9OkeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbelQ-0000000FNwB-2JOE;
	Thu, 10 Dec 2026 14:04:52 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbelH-0000000FNki-3yvh
	for linux-mediatek@lists.infradead.org;
	Thu, 10 Dec 2026 14:04:45 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so18986195e9.1
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 06:04:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911481; x=1797516281; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+wLEegnbTDbWIWudqnbi1oJtb3bKzBQULaOv2nBJ3cM=;
        b=QOpugBdk14E0pLrSIlAr1TKR2PTbD2uJIrHp/28IlVlYV0TtgL3JgoCmN7mwWxeDJU
         Pu7IeKoZL+9K113nlWeDeVO58pEGkjwSwmuwKPI02mMYvonLcNes6UaZvU+looxVJNUo
         khZwkFolldIKljZg3e5vWD+upQhQF26hcunPC7f8fqsR8gfDwGj9VKnLOVkPVDQMMXKI
         GuRQj9GkpOGhoXe9ideqMMJjSMPvpjSXCl6C/k4t+2+eNV8VlVa61cXG1Vg0Kk7zd8gt
         eZRWRsz3FoFEzltyMRcX/rzWJ7NL0PVweCAIvJM/IbwsCqME5MRe2FK5flqy31eoHi0K
         8B3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911481; x=1797516281;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+wLEegnbTDbWIWudqnbi1oJtb3bKzBQULaOv2nBJ3cM=;
        b=bDUKqFcegWxkR0EO6MolKWsPMxhNoUGZxbj5+c514Y42ulYXk77kGI8YwZvch5jVVF
         MWqIJ2Nx3d1ce+IMm2+sKQpKL8QnVWOlc/j5Ow3WqMRxYcsyQ8MmF06Zg1PjGMlb1Sen
         uuU0zQiG8S22VbBSPPihhhySbvxSckwH/kjG7ttA8tec+bmM27xUPDVAdgSOMtcj0RRZ
         2jpJfhdOPKEWEEo24EShbMRvsDMX1aIeCpaGKkJ4OVlcA3PMvTyGmsDFiiHPDt+1MP31
         6h5OyU28g2ZjPMaBtw/BCRZ/nv5G5x9veOR5kT9TFCYCSBIJm+M429umWBCN7pFBv00q
         zh7w==
X-Forwarded-Encrypted: i=1; AL+hErEDHGU3pYCML0NDwJlZH4FqMpE+2iiYQvOupSh/HeO07M95BvI5yQ4ecTRu5grQGByuuj7n0Nhkyz0uJ5P/1w==@lists.infradead.org
X-Gm-Message-State: APuU4Z8F5jo6O+kGS3FH/Pm1tmxTth5pPiFp6yzQGJd74BpeUaHQsWmx
	B4i1Pr/E+QlUo44UXnOob0LPJUYW2XpZAx3Xxyz20KOvajDLFMKu3xEf
X-Gm-Gg: AZFdTZeZLV2SyBHWmZdBzL56i10U7/GZeqYlENh4V7BOG/d1jbB/lCzE6Z8dngF/Six
	76+4jvy3JjHSd0wUT6isj6W67lXyFgoWvTabNi2+r0jsTl8Rm9VKtEj0d1ovn/j2CLzgcOpUls1
	uzX2JSin4FnOECtxBO3OA6HNbucExtTb0OiqmSMfqHzgSwcLyASHvfkKr13GemYtFPzeyG4KotM
	cMV9HM0nhHFmV0hGwzUpmAhna875+L3hJtWOnsRkoqijt6rjUGeKd3AsAALIb0r+y0R6UcqKSgD
	9pSaGDOHoPzKRxy08mB4qDx8QGwiNUb8gTTsIRCJ75e1nxkitLqasEMr9HaCFIAcNiOw+JbPT2L
	jt2yGbiYdAMsGQWfSYXzCVCgaWuxsuoOS2daefLnxelKG6oNtddWjI6UL4bf172sQbnrcydKbKL
	Nb/qd701LBMPSmGetkJbOwCNS0dTUQMNxBOrOcmYPN+4Z6s1ncEqaG8dlgcj8IcasnahLcAqX2U
	db7Pn97UYxuy5E4I6Bu70/E8dyoJgBtIRl+13SK81yLc8wXok42+PmiFaMMfwEmU9mRUGF3VDlm
	Q+cz44iAjadp7XuI9NLJnE6YD8f3UiAqb0OxwoUu6yw80GBJ/HRsq/rHzq2LW3MCZSst5ORbdAf
	2PDp+8ichqHOjFygpmGijF1NKLlAN8WVqTA==
X-Received: by 2002:a05:600c:506:b0:4a1:fae5:f2e2 with SMTP id 5b1f17b1804b1-4bc0ecc49a4mr72952125e9.4.1796911481409;
        Thu, 10 Dec 2026 06:04:41 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c75sm54045965e9.3.2026.12.10.06.04.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:04:40 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Thu, 10 Dec 2026 15:04:19 +0100
Subject: [PATCH net-next v26 02/15] net: phylink: keep and use MAC
 supported_interfaces in phylink struct
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-phylink-generic-pcs-v26-2-5d6de3c16e33@gmail.com>
References: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
In-Reply-To: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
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
 h=from:subject:message-id; bh=Yxl0+Ae8EqqsJLfoutzVvEYQc3zTbGLx8bAXEv1rrAU=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrGrFvD+O/Ge9uBvI9SENL+52tysSio1LP8zq0d
 4gTX+h3cB2JATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCaxqxbwAKCRCsAB0Jrb/q
 1yIfCACnukwEWUzpoOHWe0QdTea0apyLQvvkajyNR0vj0Nj9GTIUxzkzYlkWvdkHmz3RcryS9Rj
 yEHlk8FHaPXF8d++R4BZUFJiKTtZsREEdiZX+x+7PEOAu/2T2b6XriRzk9NPJbC97WASi4BAAWk
 QzcFRuSY5LdzmUfjhpO6E6CRdX0I9xj1HlqOfpt58r2MH/cootjY4IFe1EUJqjFZRyQX+RRqXAh
 jekpPVha1bQr7Wrcbsuz8AHP99nf2En/xytoJAWvfzsgY4RoFMVXiS979L5nvDVeGsGa8wQBn2U
 FQE6QiiGfdlvJyY+mj64G9RYjrNhoqaZbruqH2xbiqnW1l9B
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_060444_046145_8DBA1994 
X-CRM114-Status: GOOD (  17.20  )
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
index d53b60ef4b1f..a4368925f434 100644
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
@@ -3078,12 +3087,12 @@ static phy_interface_t phylink_sfp_select_interface(struct phylink *pl,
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
 
@@ -3962,14 +3971,14 @@ static int phylink_sfp_config_optical(struct phylink *pl)
 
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
@@ -4207,7 +4216,7 @@ static int phylink_sfp_connect_phy(void *upstream, struct phy_device *phy)
 
 	/* Set the PHY's host supported interfaces */
 	phy_interface_and(phy->host_interfaces, phylink_sfp_interfaces,
-			  pl->config->supported_interfaces);
+			  pl->supported_interfaces);
 
 	phy_set_upstream_port(phy, pl->sfp_cage_port);
 

-- 
2.55.0


