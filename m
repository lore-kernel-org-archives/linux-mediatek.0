Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFCBB606A33F
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 19:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oCtyWnyk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DjT91PWh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=; b=oCtyWnykEZC6Su
	xnB3TcZM9z+FMCt6C8VbLAN3EOAXYVw19dnso4In93DbROYePezwRNkbcNgQeMjtjtWAqmcE/Z1UA
	k2O5o8rrcFZnqDvNV1SYSGxu0duq1Zlf6opnIQg4epdWHMZpL6jnzRd2m15cukDBMBpi5Rf5zLRY6
	tNhskvWFujkHQRfTYSIoUj3x4aAvhH46DJBRd6Smof8BNu1NIuDLWDG/qCo9aGaS17RqQSbYTj9de
	SiFmvS8hjg2wSeIE3fZmY+C/TQh1Cl7UtoeBYdj47sZ2XhyubcXIG11Xt3oU//F3Hj/LRlo7N5zdm
	y0jP9uYO2jU8WypQaMkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNRO-0000000DAG8-2blE;
	Wed, 09 Dec 2026 19:35:02 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNRM-0000000DAF9-1y6w
	for linux-mediatek@lists.infradead.org;
	Wed, 09 Dec 2026 19:35:01 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-492690dd5daso1090257f8f.1
        for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 11:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844898; x=1797449698; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
        b=DjT91PWheAXdJOneAVm6G+tMYpIeQcQhDABEybtm8uvCgImfblgfWe/daI9s1Hg+iM
         IV8/xUg4SwVTI07aBHSByzMVYTY0FQkGRznIPFBntvoKov3tC931j9kfb62icJU+ONKN
         zdO+nGBWhphHYoi0RHFbW2dVpFyQCzXU0XLV3XStuEa+2U8a6/Ag+Et9ewRHJDiKc4t8
         uG3PWOddn5v5TtbtVjQ59VvIH7wnqKno/dx4HXPNGIom/oOQ9uX7jWA6vsKr9U1n8Pmh
         iJ+hYSv8Cz2I/n16oh7IlbpthtMWKLqkCKOx5EXDphGHASDtjBkcvW0JjWVRed8ObS7c
         c9sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844898; x=1797449698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
        b=KdZQIFGuqt/Om7yqMS/BPYG92rL0iAGqeUP1QVn4u9Ks9IGQOFVK4Ho26jZNUjFhyT
         OflGY6oB53dYV2/zpd6imkTN1GQP6BRG1xIXfDZmsN01fYzSKmH4Ke7bSaN2QbZy4eYf
         A7kl7DMd2+sixvR66wZNSy3rJEAwP9txKJ7fQd8iLgQ3nwFwSnXdncWgbWg84i3VsNA6
         ZWbwg6Phlnda2IGPOcaoAuGRsvsM5vdiBmUSkNTYCeAIDWGnUHYpl4xkuVwBWBi+vV4J
         HXF8u3OZ/BLvpAYpcWgm+Od9o6fzcfJjm/hLlD8fwaF21Sm3gS36rpvYqYtN46H1+jaR
         hCGw==
X-Forwarded-Encrypted: i=1; AL+hErHDTYgVPIuJTiBMSrYH5GLB+NWnXAS0xIKndh9H7zVBqpyr49RGXxpm6zPixlxlyEgGxzGChu1NMM5sRQW7Qg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEnNeXdavd1lKx9PEl1zrBZOlRyhcGQwHS1ZbpxXM0PHD5vJlJi
	XgxGM7bndZa+bLCxPxO0eCP8ynICeyF/pLr2B/xCsK6QbLgn8lyHv8PJ42iGX36J
X-Gm-Gg: AZFdTZfuKVDSX0cQNU2Kev8AVfvBFY74EV/2WPRcEfzpjvdzbC6RPi+Ly9gdoO50bHu
	iN6Q4+jk3rW6o0KN1+LFi4bf84+6hOcVNKxw5ifM111VEWttkBdzjqhkJRlTo7OGtT1wW5JJoQ1
	EjKYxQYvLAvSaC2ZQkmShJn/yOKWb3RWeR9CpJyBI/XiWdvd7jjqzWRCMONhpl6QJaFz8g9cD1M
	VSsRbKeMwsmuXc5qJ004vfKFVqQSozin+hRO9h3dKaOXsqe0igN/hH5vCYXUYk2kFziIQV3ymkq
	kO04RAu4wVwC0pcDt2uo8/OAAGx6GyQ9hgamg8kYy6zzpt1ZpyYzQ/TA6qiwC6jwVlZpskbo99L
	3BIH/VmDwBJKAj1klHn6IB57t4bDFq8H/KxPsWWchIsooIC3Z6+WDwZ4i9qguOP23lZg/Eu2Ojv
	H98glyAV9xIDnb7DfQ/CMikJ7ljW7oHDNzsBmfgb8nCUjZDXzH8qCQXntnlSbn88vH6mOhCK2dx
	ctc6T9Ruvj22XgDQ1rgGTNqbmMJY4PCepjCEva1ODm4kwi+YpTyKqGJX4Nmth0uunnOejH/55Pd
	LkbZOv/3nyCW05EPCE1R+opAA+toSOnCKMhZGVwsk+svFd31nIzzTn2Hlg6Lf1x4QPeR9Edftnf
	9xhA/OQBMdhyI9CeVPitNFo7At6FRwTOGkg==
X-Received: by 2002:a05:600c:a46:b0:4bb:e561:dda3 with SMTP id 5b1f17b1804b1-4bc0ed3d1e2mr71380555e9.23.1796844436753;
        Wed, 09 Dec 2026 11:27:16 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm8658055f8f.38.2026.12.09.11.27.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:27:16 -0800 (PST)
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
Subject: [PATCH net-next v25 12/15] net: phylink: add .pcs_link_down PCS OP
Date: Wed,  9 Dec 2026 20:26:36 +0100
Message-ID: <20261209192644.816952-13-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209192644.816952-1-ansuelsmth@gmail.com>
References: <20261209192644.816952-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_113500_553648_7071CF8B 
X-CRM114-Status: GOOD (  14.12  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Permit for PCS driver to define specific operation to tear down the link
between the MAC and the PCS.

This might be needed for some PCS that reset counter or require special
reset to correctly work if the link needs to be restored later.

On phylink_link_down() call, the additional phylink_pcs_link_down() will
be called after .mac_link_down to tear down the link.

PCS driver will need to define .pcs_link_down to make use of this.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/phy/phylink.c |  9 +++++++++
 include/linux/phylink.h   | 12 ++++++++++++
 2 files changed, 21 insertions(+)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index e5483d3d72b2..031a63e9054d 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -1396,6 +1396,12 @@ static void phylink_pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
 		pcs->ops->pcs_link_up(pcs, neg_mode, interface, speed, duplex);
 }
 
+static void phylink_pcs_link_down(struct phylink_pcs *pcs)
+{
+	if (pcs && pcs->ops->pcs_link_down)
+		pcs->ops->pcs_link_down(pcs);
+}
+
 static void phylink_pcs_disable_eee(struct phylink_pcs *pcs)
 {
 	if (pcs && pcs->ops->pcs_disable_eee)
@@ -2052,6 +2058,9 @@ static void phylink_link_down(struct phylink *pl)
 
 	pl->mac_ops->mac_link_down(pl->config, pl->act_link_an_mode,
 				   pl->cur_interface);
+
+	phylink_pcs_link_down(pl->pcs);
+
 	phylink_info(pl, "Link is Down\n");
 }
 
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index adc2ad06f6a6..f765e56b6ee7 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -535,6 +535,7 @@ struct phylink_pcs {
  * @pcs_an_restart: restart 802.3z BaseX autonegotiation.
  * @pcs_link_up: program the PCS for the resolved link configuration
  *               (where necessary).
+ * @pcs_link_down: tear down link between MAC and PCS.
  * @pcs_disable_eee: optional notification to PCS that EEE has been disabled
  *		     at the MAC.
  * @pcs_enable_eee: optional notification to PCS that EEE will be enabled at
@@ -562,6 +563,7 @@ struct phylink_pcs_ops {
 	void (*pcs_an_restart)(struct phylink_pcs *pcs);
 	void (*pcs_link_up)(struct phylink_pcs *pcs, unsigned int neg_mode,
 			    phy_interface_t interface, int speed, int duplex);
+	void (*pcs_link_down)(struct phylink_pcs *pcs);
 	void (*pcs_disable_eee)(struct phylink_pcs *pcs);
 	void (*pcs_enable_eee)(struct phylink_pcs *pcs);
 	int (*pcs_pre_init)(struct phylink_pcs *pcs);
@@ -697,6 +699,16 @@ void pcs_an_restart(struct phylink_pcs *pcs);
 void pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
 		 phy_interface_t interface, int speed, int duplex);
 
+/**
+ * pcs_link_down() - tear down link between MAC and PCS
+ * @pcs: a pointer to a &struct phylink_pcs.
+ *
+ * This call will be made just after mac_link_down() to inform the PCS the
+ * link has gone down. PCS should be configured to stop processing packets
+ * for transmission and reception.
+ */
+void pcs_link_down(struct phylink_pcs *pcs);
+
 /**
  * pcs_disable_eee() - Disable EEE at the PCS
  * @pcs: a pointer to a &struct phylink_pcs
-- 
2.55.0


