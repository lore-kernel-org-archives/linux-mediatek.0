Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27ACF606A333
	for <linux-mediatek@archiver.kernel.org>; Tue, 22 Dec 2026 16:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rr2qZEgd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XkJzJ4Rh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JP7cdiYl4NvOkD5NK2aI9PeZq+A5wFvRJxPk7H7IPq0=; b=Rr2qZEgd+iWOfy
	lMfPygcc45mLFlyejwD8xrTBWt+/gRzF7jo9ZQB1Lu0ScD4K39V46T9+cs31N+xcPm95G6m+Wc4sl
	mKYqe8InQ5Oz752UUyG0CIIgGspOI4OKA9DQyrCclVkWfs/r7YoAcqMv/s7YZx3vmL5e5k2STW871
	ZxtbDVtnU+ZwSKfBQE+A/EpTKF3qtdD/C5huiVyNM+mMVj/sWOyBk2y2ExJZNi79EXqWOLGCDDg/Y
	GzUlB+MIas/TtNqJvFKhoqomh6gE7ZYNG53Q30FZZyVKAV03l9VszJ4x0t/poC6Ssw2HJ3VosDCRs
	PXN+/8Hr+8MxjLcdq0bA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2ak-0000000B2xG-22Ca;
	Tue, 22 Dec 2026 16:19:58 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2a0-0000000B2Ez-0HSV
	for linux-mediatek@lists.infradead.org;
	Tue, 22 Dec 2026 16:19:16 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bd84544573so7278315e9.0
        for <linux-mediatek@lists.infradead.org>; Tue, 22 Dec 2026 08:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956350; x=1798561150; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JP7cdiYl4NvOkD5NK2aI9PeZq+A5wFvRJxPk7H7IPq0=;
        b=XkJzJ4RhxrIMV98seoXrGWioDrxhbimnsH825Z7Lg+lFIsZ1pCgydmUfHJ79iGeN7Z
         KvUZEI15Droe9F8TmGOYQTiFaCK9y3fd6qWp7jeYerboIEavYjCgc8wwPosfpi9nodv1
         mQttGD/wPtpaOflfYMmzTQSCDeBOzDQviC9Mac7ieytR0o8y/iNVexgtvwmzoJnhL0Kd
         rpniMN7EQKhTzENR1QYR1xF14SUQifvnVThEtZa/PmwLEU/W0rrz1EZgeSa8yj1jEe4s
         kh7gERamn5zL51kIa22OcoxG7e6bRxhotgFPyTWX9nLuVBSsZBX9olOzzNqKTUANmCfR
         rZsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956350; x=1798561150;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JP7cdiYl4NvOkD5NK2aI9PeZq+A5wFvRJxPk7H7IPq0=;
        b=CqLET407l8n+3YPYdfPA75QUSPrmaBJ6rPUg7Zz6MlK3x02q8UZJxl6TfxYnu0EhPx
         Y3NXtllE2UI7aLz029GqvMJsNy8oR0HdWY0DeJ9O2MtuAfujCn20aomqRxvpdlkNWTT5
         SAkEmcmaWHYTVS95GYOJfI6e3+O6aWHKPk1TOm1OTp88MU4Pj1h6041gLF1Eh0KnSm4m
         kS43rnHLItf1iL8/oW6BTNnzBI6r3uVDFTkNk/oxksaqX5CuVcaFHlBuuTzuKl03wxBq
         BlFFaD6x9UUH0gyagVuE+B9cG4IxKgKARsn99skOBcA3mYXmcOjSF/qyM5hNG1OkumZl
         lyDw==
X-Forwarded-Encrypted: i=1; AL+hErF2a+quVjTxIRHsrCFpg5TIEMus/egAemtLaKy8C5FN89gzOIfVVKb2V7GZO+swU1d/P1HgE4k8c2Aggiu7Jw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEXTdoJjea/JcepptmuhjrgBBzh1KGqnUXpHf60M55fDiyUKoId
	033dEA8wluEc7H6/dTkRd38uJBsir8nLPnd/FpCGMqkysm0qhLfnGeb9
X-Gm-Gg: AZFdTZfL290wXj6jTvSHSTUOKqLOutITJPsQy2yPPAlwVVPcn85kwODYP+kARozTjGf
	m6RLoOx4HZ0ov4HNlFsS1xx6oQSzWsw7u8k4TOZkRpu/fwArmKpAEapYjRa38lW5CBBZDhTAKuR
	xpXLtB+NXNgHOp//FD/+buzJPdLd0d2XtMiet6Ut/F8Jk5V4C+oVDyMmvOwJjTEshC8KmqmSK4+
	M17MFimLWtMGJx7CYPaOKdTgsC9BIILkh1g/OV3zb9DBcJaW8o3KecWWw483EXpZ1GOxfir6IGX
	9dEXu/jLdvZn4sJa/l2yY3OiV6oUkpQ8lOP6m7l0/PvLX7ey9t87CtEsJmvBk7bF25zAtmc/Dsm
	HeccqXhNOScHVLLvW4E+e/rDjQ/VGjL6e/pMB/FCVOInVEQTDUTuKKLlLQK9aPYNl8olPaH6ngH
	FvTayXj2/o1Ae+xqoLlk6QqViin83X5IPJN1XN3NDfncOhfQUxNDBBh1y2MOEVh9l72h+LWhONe
	zv4/Szc9tlz6rGCHh0sFaMWjYyahXitojNkhMhPxQeJT5+1vsgZgbF8SuA8dA3uPNmFo7neuzRY
	DKtVDbtdDjFzXpGDEf0XdYQKPDAw71/2p4klCMcQJLF3qCxVraZmP6CkUTHQiWgkDCgz5M/D7QZ
	eaJPS5t2Hn3MoNiqI/dNQF/oy
X-Received: by 2002:a05:600c:4f06:b0:4bb:f74e:eafc with SMTP id 5b1f17b1804b1-4bdcf8bed1fmr50849075e9.31.1797956350225;
        Tue, 22 Dec 2026 08:19:10 -0800 (PST)
Received: from Ansuel-XPS24.localdomain ([109.52.225.136])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4eedde09e1asm20807395f8f.5.2026.12.22.08.19.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:19:09 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Tue, 22 Dec 2026 17:18:08 +0100
Subject: [PATCH net-next v27 12/15] net: phylink: add .pcs_link_down PCS OP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-phylink-generic-pcs-v27-12-b8ad23a7bcc1@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3285; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=X+4gR1RVd93yd64aIVxXCir1k0LWLbpydYUTxvCAlfc=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrKqLCI2YBUWsMOpUdzr6PRbs+BwlyXZ6Z/rNOj
 mIezUlrJs+JATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCayqiwgAKCRCsAB0Jrb/q
 14igB/wLbtvSsgYqrhbuK9SKTn2UVO1xdSWI8vWmIT3pYXwMVgldDVsOMxqITMJ+3lZKHiKtu+5
 Z9s06wgy+oRajra+XmkK9X33i430DYalq2Xk5gUBT8TcVnh/5+bxnw+lz1ZZljU0mdVtUyuU/vf
 cGqsiXx+vAv0HsHl2aRxqNxFgq3XnuiGQ1AlQeqtisJAWuN0mdNRUQqMGZTLaKweI7XRdpmDEw4
 89n/Ehr1imQc0NBbVhYamn/KxXunaZPDYenGs5v+vtz3hBfc1YqVs6/+vm0e8pIG/6hdB4rqB/d
 wSWnAfXwu2+m0l+7kBu5HabObEvlu2W0hbZY/ciDztin/oRe
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_081912_174681_7D6E5F45 
X-CRM114-Status: GOOD (  13.90  )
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
index 2e6a43e279a2..c8493cd6f295 100644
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
@@ -2058,6 +2064,9 @@ static void phylink_link_down(struct phylink *pl)
 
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


