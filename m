Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B951E606A32D
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 13:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jr2nExfb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sej1TikL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Vta4r85+J1pa20RCwZc/GQvuoyca/903272l2BcRjfY=; b=Jr2nExfbq2nirk
	8W4b9OSgMzACpf3eOM6/D6VAbrEeBLdwZlPG/lGhg7seQJBewY8UvYAxt+Nv7+YP6vq2ep4Dow7BH
	sgacjux1oowUq2FI2G9BszcT0jAkPgWVY8uFyRMN9wRSiu9BbetcAdolTN8/Bel+dVfn8JsWkybUC
	Y6Q8rYGrtitp/vJtJqwzxwl9BFmX82h6m5pYDQK9u4Y3b464797n5ZNZLQCV/yy5MFXvzKpP0v/Ej
	eAL2EktgDMDcYLCTsYqpO2ja0ZtbJhpTWYQ0EbW0Bw0x+tMUwv3+k+JZ6dH58ruSWCVaJoTqF0Hn2
	WFW+VcCFKBWLh24txCmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavcb-000000098jn-1Peh;
	Tue, 08 Dec 2026 13:52:45 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavZs-000000097Th-01sW
	for linux-mediatek@lists.infradead.org;
	Tue, 08 Dec 2026 13:49:58 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-49d05d51553so31511835e9.2
        for <linux-mediatek@lists.infradead.org>; Tue, 08 Dec 2026 05:49:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737794; x=1797342594; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Vta4r85+J1pa20RCwZc/GQvuoyca/903272l2BcRjfY=;
        b=sej1TikLu3QTW3G4iUw6whABMtKeX7Md0MmJzwhBE11TaI1V7p3TmYW+XHWYc/q/kw
         8Gc30biPUpe01QWZV2/1X5bgISNSF2O6od7kgGsmMYoDh0bcRyMbXw5VItmB0KyLORn7
         bfFtUj6SUBbT5i/wCjN6wz8h/RMhfknHkLiniOEmFFFRoXBSS98naeKsM/P8MHWu5No7
         tUPm4pPn0hHSKkKqgntIJu2J6zOW5OoGcXH7uenpUxW5j/ikLAkJiV/jdIppmt8xwpcg
         DEFbADZyrNy/zHA1FpVlbAEZcjvjZZ9UNAfhBPQUQ1Jw51tCqon9k5BLaEBXPwvq5gmg
         bYsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737794; x=1797342594;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Vta4r85+J1pa20RCwZc/GQvuoyca/903272l2BcRjfY=;
        b=nOHymwrys7p8bB5Co733At27DbHQ5d14k7GoLCxQ0h/jVAwKuQVlTkP5e938nn/nO6
         legkuyKZe4WX2TwPB+RuotQ1Wo/gx2U98d2w4xhfxwYyZtodGTBcoeVJni12ANHbJjPe
         PAzM13vav9gwFKshSsWPeFiNSmDsxpo3CAENk/wwuxwudHckbZ4i/RI1/28GdACoKbFR
         Tb2KTrrMuf1Y6hVYr01AtXwFBfBEk3QSFk+wY3xpW502Mao/DHDjSDu+6V/lnAW0vRAQ
         tDAf0+WFbdl3hhRvG/R3DMqX+ugKfxnIfSoXt2KPgqCpZY9ng+EtaamYXcLyooJTkx4S
         xeXQ==
X-Forwarded-Encrypted: i=1; AL+hErGKdYqJBmxHx9mQkMxUf5xsKYJUyulyzwA7dLPPkYfnuuUbNrsMptZrYpZJyydfblW1vVA0r0oN4kfrmefjGA==@lists.infradead.org
X-Gm-Message-State: APuU4Z+PSS7Z1KGpscpDGfm8SPHYIpPQG7q7+qepP2Fv2gOD9NBhh/xT
	oWwYI+kmp2Cb9qxM6QgMoSUcVusXKyVfPMiTrp/uO8Z8XWXNB6Ls2m/V
X-Gm-Gg: AZFdTZcgZTeS7lwMkxAmJdTrX3ghwlxNvt71klyuyXEtiaO6dmZp113aGcw+d+1f6eJ
	wvL1ZiD3C+V4P7xBqVJdw+B71CPlDoEdsDyHEOS5/QKfwPbvMjSoABButwqPXN/FeFqAcAp/Swj
	xi91AI0A4wjUE0Ja70llb14LCRUwIZUTeC8fzVnon97BPDdTNPtgqLIRp+vfMvw4sOOpV+6IRbX
	5J8Kxw1umHkVeIyVNb6Qstd7odTDYTEDuVfO0JBlaKqcAaT/r/twJd73oG1UY+iNi8M/YxNSBDP
	D4Rg998g+MejaJYuJnjfGqKnDAlLlDubsoLmsI0m8yptYb2oBt0GWWAElyYf5LtsYjvFR0O0qBn
	ax8qymNaJOfl/kvXumhK8j/a9+G1Fb6AQ1UgzkDPWtBLQgj725Z6NWIBRSws8wgnI82l0yYCdcM
	uYAUdexBbVamA4w3Hra30+kQyStiN9Uh6pNyqhUF8mHfRlFg3ckRBtKwQrlepPFc1gaQli2iYFi
	VSOT8fz6APH/T0ZXz6NG0xzCxnWvMi05d+cZi1QJLhKszbJgbMRHSdt/82Q9mlsoeQyAOVN7kEB
	KmWEyrosvMGpTGZPmhDIiAWqGSQRLv1O0oKOCPkVBNMqw9Qkj6eLx1xjIUK4rikX8VMEQFqrOEO
	gj9PrUE7lX3+8iTU8190=
X-Received: by 2002:a05:600c:848d:b0:4bb:7007:4a5a with SMTP id 5b1f17b1804b1-4bbeb8d50f9mr278124595e9.23.1796737794315;
        Tue, 08 Dec 2026 05:49:54 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm65540335e9.1.2026.12.08.05.49.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:49:53 -0800 (PST)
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
Subject: [PATCH net-next v24 12/15] net: phylink: add .pcs_link_down PCS OP
Date: Tue,  8 Dec 2026 14:49:06 +0100
Message-ID: <20261208134922.236684-13-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208134922.236684-1-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_054956_161343_9A634934 
X-CRM114-Status: GOOD (  14.16  )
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
index 1a0fa33c4368..a1bca2b1d087 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -1382,6 +1382,12 @@ static void phylink_pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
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
@@ -2025,6 +2031,9 @@ static void phylink_link_down(struct phylink *pl)
 
 	pl->mac_ops->mac_link_down(pl->config, pl->act_link_an_mode,
 				   pl->cur_interface);
+
+	phylink_pcs_link_down(pl->pcs);
+
 	phylink_info(pl, "Link is Down\n");
 }
 
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index 9ce66b034437..d53319e67f77 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -531,6 +531,7 @@ struct phylink_pcs {
  * @pcs_an_restart: restart 802.3z BaseX autonegotiation.
  * @pcs_link_up: program the PCS for the resolved link configuration
  *               (where necessary).
+ * @pcs_link_down: tear down link between MAC and PCS.
  * @pcs_disable_eee: optional notification to PCS that EEE has been disabled
  *		     at the MAC.
  * @pcs_enable_eee: optional notification to PCS that EEE will be enabled at
@@ -558,6 +559,7 @@ struct phylink_pcs_ops {
 	void (*pcs_an_restart)(struct phylink_pcs *pcs);
 	void (*pcs_link_up)(struct phylink_pcs *pcs, unsigned int neg_mode,
 			    phy_interface_t interface, int speed, int duplex);
+	void (*pcs_link_down)(struct phylink_pcs *pcs);
 	void (*pcs_disable_eee)(struct phylink_pcs *pcs);
 	void (*pcs_enable_eee)(struct phylink_pcs *pcs);
 	int (*pcs_pre_init)(struct phylink_pcs *pcs);
@@ -693,6 +695,16 @@ void pcs_an_restart(struct phylink_pcs *pcs);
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


