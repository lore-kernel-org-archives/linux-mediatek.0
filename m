Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A55EA606A331
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 14:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p8xt+q7t;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Yq33k00Q;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F5G6O0NE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aKCNdLPzZ/Z3VUUo4I17NBDOFlu4n6IYw0yZYH3XEUU=; b=p8xt+q7tyibdNG
	OY8gjp4w1+O525XCni2MxiR1NbjdTERrKpIjnb+/fpTzHrfDfBz6gxvlD0yWYFVhvLb06gcxxYoz6
	/WWqP/rgCdFmcsxjv7EC7QxyICTp3ZJDtpYIYT2PnJkdP05MsbcwLgfYWsFB4QWTSS5Jgd50pobio
	oABrCQtZrAH9z5Q7PzUxc3vPw7ebfXB7Yf8VqX3FZfhWdOajZ3xX91wQcPjVTlqc9/IJdg3yZbbE0
	eUFN5RWM9qdDHiy3NgsZm0lcCdmPV0QgeqqIk4vOT3uADWkF2gCP7LARGDAkJT6S54KTBTUenybNo
	J3pqIzIVpeu5Xcu4lUEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbelo-0000000FOe0-02y7;
	Thu, 10 Dec 2026 14:05:16 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbelf-0000000FOPM-2gag
	for linux-mediatek@bombadil.infradead.org;
	Thu, 10 Dec 2026 14:05:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=aKCNdLPzZ/Z3VUUo4I17NBDOFlu4n6IYw0yZYH3XEUU=; b=Yq33k00QjWTiz2UN0m39tmHogH
	EiMr5zzBUKMwlVm15BaN7vVYtWeDbbtUGZCAbxLQiI64K5CQlDMULgXbAjqS67dg0sP81glFJfy0a
	tkYeQcDLNCU/gFmCgvMbzO5EeKx1MHNhneNLs7S+MnpVAcYQPsU+/PvdG/8LBoV36wpjBIGvN97B7
	XEZKmYDja8YFxFvffpndkRu9udpfjv1K/T6NugFNKj9obT84whg2J61wS/gw3oIQBTocMmUCucdN/
	RSixx0l55uhAb0II1bzvlV8/iPK9SFT/wXOySv4j+umGIPx7FCS4eboJ9MojexdCpJKFbs9DCWcZ1
	cNI0dQOA==;
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbelc-00000001iwE-0fLS
	for linux-mediatek@lists.infradead.org;
	Thu, 10 Dec 2026 14:05:06 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so15945515e9.0
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 06:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911501; x=1797516301; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aKCNdLPzZ/Z3VUUo4I17NBDOFlu4n6IYw0yZYH3XEUU=;
        b=F5G6O0NEyvoZE8ogzgKMCgNXZJ1L+MbR6Rcc3MUb5qfbAj2vMpAezkBDoWKgEqCprG
         dcUk2q6OF/Gtr5N09Xi1Rd9DQ/GRVpPql6gsE9hWoOgVyd34c4whMQaZ4liC7IW03u64
         2dMmUpEnSPbtRLMte8svnHThrsePWytsiv6zExvlCjyoE3yoDmGhmjP/K+D8Zjm6JaVo
         99pbWsDkDj5RNEKaAdwjs69pMWkoVDUjPK6jSYaLgqgUosBRLdNwIYJ6NjMiZRZ9IjJQ
         snT51ew0JkmCYb3sQDLnYsDr9usqCHmK+7WZnjQkOHvJfpVRHy6mpaaxT430d0uyfoVo
         XhFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911501; x=1797516301;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aKCNdLPzZ/Z3VUUo4I17NBDOFlu4n6IYw0yZYH3XEUU=;
        b=hVQsonSUhenR0t/BZMvKcKXhgpuY6OoywqnvqCxEYuljcs8hI7uhfGDJALp2zmUiAE
         a+TtaL1HbqdMlKwm6WWie2ss0dnZUAFF/KHZ6WG4kwscXNaEMG61g4EFOKBbvLv6rRgv
         kGcGhf8l0CtMrMOStz6e8DBRXme8Es4ZFo6ty79jBhyxNP+gPctjZd0b+uwBy6w8t4rp
         mmKoQMViq/8/8yWvlP9n0ge58VKVM9FLioneZeilevXMHGnYSwsSFPG+DMF8iAaDN2XO
         gTwSryzqJfI4DGLPtRRanjY9SrU8Nma38StxfCyr1jkyqnJh7YdJAsjvQoWsR8XykUPd
         F7yw==
X-Forwarded-Encrypted: i=1; AL+hErE2jNT8wjXBBYql2F7VJvCDSNRWFYvsohN6l8bw3ugYBsGf77l+jgR+yWRcPV26tGQbqRoIOcyqcJdK8pwPPw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/QYCH40BEviqYEXQP6F5zpYRvZuSWa181WDDDW1uGDa4zdish1
	bY6Fk4hyRimXglKdtBzhOuwa8XIF/kG7wU+2NdUTPxowbmgKp2pTONwm
X-Gm-Gg: AZFdTZfZ2S9HhKKPtZGmwUDlS5vcGhmIN75KHSkxLDTjNLRiO75EIpj1XK/LqPIWKBi
	pXEwON1ZFg2e9nIrLpqcPjvekAB6YCMvYHTSNmua9U4mq8ne0Hu61yIlXHvtHIXMSrFDzXizyjR
	DRsHdIni+0EUNGKf50vry7guj+u+ADQqC9zX92OWIH7EK49vvOcjuln+4PhzmNCorqYxV2LOprn
	7EecgTXCylPIIcFBaf2KFQoOhYqfM1SGp7A3Faij4KzylN4IxMqCnAVWz2ECsh1IGb+qToLNg33
	rLT06ZHfYSKm2s/3DD6EafUaRO8r306hlwg9nXcyv6PQZlezFRAmUJPuMEBVj6S+4p2Ur8FYG/k
	hd8z4WsT4geicMN7bdt6KX4ga9ZcQMPcbRuHITflmCFZoWzZYl8EbgMpDUi4+YvNL0y0GQRp/1u
	gI+uaPM6uh9ruTtiT4GwGPxShBrQIzQd98O3X/CcNwf1+NCpiKgZ64ql5sIDFueFxJl/paU8B3s
	9i9cB4UnalKwjPYpHdrD76m22iNsDHyqKr3lE/NmL6sJOg7cG7kz+IhN+jh0qyDMl2o4hE0i4JJ
	3uycsK6D1p8QnohMjGjxPTcoHHPrS4PpOTuY/pFZrpsrP0Scjt49+PcW6OhBps2V1jFsh3eRaJy
	aU630lHR62Kqo2BzCYdcEZO+fCEaaCNBULQ==
X-Received: by 2002:a05:600c:83c3:b0:4bc:22df:90b4 with SMTP id 5b1f17b1804b1-4bc22df928bmr24538095e9.20.1796911501358;
        Thu, 10 Dec 2026 06:05:01 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c75sm54045965e9.3.2026.12.10.06.04.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:05:00 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Thu, 10 Dec 2026 15:04:29 +0100
Subject: [PATCH net-next v26 12/15] net: phylink: add .pcs_link_down PCS OP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-phylink-generic-pcs-v26-12-5d6de3c16e33@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3285; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=aQeZO4TWGLmraFx5Q2cjd99vVZoOzEiMTNsUI0vlsa4=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrGrFxmefNyzOP3fziI3+oBSoi8LzQz4iLYysSl
 m/IpjuOE8qJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCaxqxcQAKCRCsAB0Jrb/q
 12d8B/9n0Ik6asbvbO4Q8N6R2Ip8qUwE3aI62v6XrENavgbkBq4lSxMrqMv9LshgWXLcF3sIT/W
 x6X90IhXonM1G2Jz5fVVQxXwmudcqFpzc/b/WweaMqqk6QWtrNM2JdXwWzYrYEzH+0xz/Ex4SDk
 Bn95OlZQqPTIYJUoOrJ6Py/Qgv/vDvYE48xOwf1irD5dLmIOy0pRu8S4gQIfK779+1F9Tw0kYtN
 C9j8Wdegvy6jkuTerFQGffZepjHhITFodT5tLEE9mSWJ1mGjy0zNNZI8l11D7AeWSsPos68tTrl
 JdjSmHb8d/8S5PUxsFMb6pLCVJ+nsl1h4xIeqJxGkBfkceBv
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_140504_507427_376D4F87 
X-CRM114-Status: GOOD (  14.60  )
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
index 0991f0f718c7..d17e41b06b78 100644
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


