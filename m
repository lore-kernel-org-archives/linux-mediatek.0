Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7992460A2600
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 13:49:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sd5yuVJ+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YUjs2/Cp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lkmPq/afRiqazex5tyZ97JoaRpSTJMMoYBIZ4qKGYWc=; b=sd5yuVJ+H92hR6
	nAAMkI27ByykndzWi/k1z3au1I1f61uqP2ritA1eTqAq/9CQCEs8s/BJ0De5TDEpvIH/11IlG7vqk
	6og2nv0cSU5e0vSMGCTztjiny7GeCsyH4rV18gl1eefJhMiQ9W1ee7kZF6L09v4ziAcPjbjC9106d
	YKvsFR1VkswKoCQRMCBEPy6GHMz7ZFMhqHf0V9JPat+3cj0Mr+h8KDZw2qjKzv1Fjr7ZlFjIqm+3u
	/GjCydMrIjk7TwLYG4Gw3weEBgfCNVvqaw9LU17OhPDzIF5V1wiJ0xTelhpP/uBRL3/vcnWQcYzhq
	z6nZi+XTAwgVqjvvo1lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavZe-000000097I7-2aYX;
	Tue, 08 Dec 2026 13:49:45 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavZZ-000000097DN-25KA
	for linux-mediatek@lists.infradead.org;
	Tue, 08 Dec 2026 13:49:40 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so4246565e9.3
        for <linux-mediatek@lists.infradead.org>; Tue, 08 Dec 2026 05:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737774; x=1797342574; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lkmPq/afRiqazex5tyZ97JoaRpSTJMMoYBIZ4qKGYWc=;
        b=YUjs2/Cp6vwf+OnYr37PS7rKn3vJR3rs3vf34c2tllOQbTGYDdpx1+IdkKv1TQbJXt
         ZU2alB2mydo/uUeBla0W+Y2/jPkuuqgMCHQRCsC5IEV52HC8XXLKof6sbfZMyT16Qjih
         UYK97j4M0A7W95lgmR3mx7Vb6gsk06seK8fQpKn8csixs5+qIMRrdrrlz4Mbys76Z8aC
         VdJA2Mq6GbhauPdz20mkw82cXI2GmZ+RFGzywwrzfY6mmFJ/hHn5Aa2TNFiqyQPpDIwc
         yVymbB8kvyp+hbCIw/aCuL0znP9xxZsho0j3i2BfqJTufKpwiBFtxB00FIKmdenVIfWM
         f2cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737774; x=1797342574;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=lkmPq/afRiqazex5tyZ97JoaRpSTJMMoYBIZ4qKGYWc=;
        b=Zq5QV7IoC6o9680wLOqla3EJP4Zn6Q8T8rrgdAFwTqItiGVf1q5Cw91y8j23VdBM+m
         TMG/fHYNsSrchRwrsZuVO39hdCwjQpQ9h8GOqZmPwuhdMO2/qVxrReOQXrv2gRrw2KQ6
         up90l8xRr86VzLSnRr4lxebLIsUBiq5uU/6BtHI0lHeqGunOxZRF09riTPS4hgqCgrlU
         kKAlFXrkxmzYoy00em/b4orsuRefQx+LAGNohAABqCGIQEjCvvX3EvGG1lhQikGC/tBv
         ghgfzzmLE4xTjnsSGGGshYzhxuJA4yvxroCilR5f4oF7YKIU40xJuIhw7M4cqaK84yLn
         PGug==
X-Forwarded-Encrypted: i=1; AL+hErErYiHORim7Mn15ZJ792xvvaOJHDD8GkxWziv/zoD3qk5iyilwWKQmDt1gjcSB4+PIyNTX7V2bu9EDyYVYJlQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/AXt2ifwJPlAUaR9rKrOT5zgoL/CKC0yft2aOspuoQbucfBKoV
	fBgx03oIVEyAmZI9dtm32YjmOR6y8WtyUw1wucX5k5Of0ks8c5ThXyIt
X-Gm-Gg: AZFdTZeMFJFmr7aBm3Fzt0IEJcgnnOlfipTiWg9ezNuluncqkz6MXYKFUBBmW6Z6Zzc
	8QgotY1hXiCHJ1xOj+obKU5BgU96RMXwPIdb2p2h5eber2gWEFC6WxYc40Fp4ItsDaNDYeRKa40
	fwrLInm9KJY1bNGITnE7ROkWdOZ6gPdJrf06UKKoZpqArHqHOazijHlf/G/fvDR3YxNh23RiqGd
	v0xtxmaZUZobjYtRn7GqDg+cRE1k4KLowrlw9wbZlkZmzmvDQrQYkFkfdiNgfOjBTIhK9wwdIf2
	hjjl5/wvud4e8VWTrDox1OSBLBuMxsXg1xCsVBJ6LiD3cVsEVX/8k3W+uoEwp294BW+/oF8T8wV
	z/lueCEYqeVaLs/Sz0hqOf+NaSTvXjByLHKK8wvO0bNOBlpxeprd/zSW4WeJJSV7ecALU1t5CZC
	sDOzQMYS8bRt5cpmV8Enrm4zgjc9NcgIsaBaCmX1HF2AqUEREXpWGoDEKrNtzeZlfXwq6UGhEAu
	L1/6T61j8s18nluifmo7fT9nFn5846WJmjhxiKtFjBDIjj4RoNnQSeabQaEw8gm0xbf3HbwZhM+
	gdIdmdje/MPHwEUrTPNiJTXs+fmS47wqYgx6H/ViF6EmDpuqREJD7OualFh98wArCKYsTVEX9Pv
	seIF+9Ff8uEYEwZlHoQ==
X-Received: by 2002:a05:600c:45c3:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bbeb876ff4mr263516715e9.7.1796737774018;
        Tue, 08 Dec 2026 05:49:34 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm65540335e9.1.2026.12.08.05.49.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:49:33 -0800 (PST)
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
Subject: [PATCH net-next v24 01/15] net: phylink: make PCS phylink instance access RCU protected
Date: Tue,  8 Dec 2026 14:48:55 +0100
Message-ID: <20261208134922.236684-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208134922.236684-1-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_054939_329217_2AC32750 
X-CRM114-Status: GOOD (  17.01  )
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

In the context of phylink_pcs_change(), phylink instance is dereferenced
from the pcs pointer present in the phylink_pcs struct.

There is currently a fragility where this pcs pointer is never set NULL in
phylink_destroy() and would reference invalid memory after phylink instance
is freed.

In this scenario, if a PCS driver calls phylink_pcs_change(), invalid
memory can be dereferenced and phylink_link_changed() is called on freed
memory.

To address this, make the phylink pointer saved in phylink_pcs struct RCU
protected and access it under an RCU read lock. Use rcu_assign_pointer()
to update the pointer in phylink_major_config().

Also correctly reset the phylink instance pointer on phylink_destroy() and
unconditionally synchronize RCU to wait for any in-flight
phylink_pcs_change() calls, even if phylink_major_config() already cleared
the association.

Fixes: 24699cc1ff3e ("net: phylink: add support for PCS link change notifications")
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phylink.c | 22 +++++++++++++++++++---
 include/linux/phylink.h   |  2 +-
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 030330a5c373..b2cef28367b1 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -17,6 +17,7 @@
 #include <linux/phy_link_topology.h>
 #include <linux/phy_port.h>
 #include <linux/phylink.h>
+#include <linux/rcupdate.h>
 #include <linux/rtnetlink.h>
 #include <linux/spinlock.h>
 #include <linux/timer.h>
@@ -1295,10 +1296,10 @@ static void phylink_major_config(struct phylink *pl, bool restart,
 		phylink_pcs_disable(pl->pcs);
 
 		if (pl->pcs)
-			pl->pcs->phylink = NULL;
+			rcu_assign_pointer(pl->pcs->phylink, NULL);
 
 		if (pcs)
-			pcs->phylink = pl;
+			rcu_assign_pointer(pcs->phylink, pl);
 
 		pl->pcs = pcs;
 	}
@@ -2157,6 +2158,16 @@ void phylink_destroy(struct phylink *pl)
 	if (pl->link_gpio)
 		gpiod_put(pl->link_gpio);
 
+	if (pl->pcs)
+		rcu_assign_pointer(pl->pcs->phylink, NULL);
+
+	/*
+	 * Unconditionally wait for readers that may have obtained this
+	 * phylink through a PCS while phylink_major_config() was clearing
+	 * the association.
+	 */
+	synchronize_rcu();
+
 	cancel_work_sync(&pl->resolve);
 	kfree(pl);
 }
@@ -2621,10 +2632,15 @@ EXPORT_SYMBOL_GPL(phylink_mac_change);
  */
 void phylink_pcs_change(struct phylink_pcs *pcs, bool up)
 {
-	struct phylink *pl = pcs->phylink;
+	struct phylink *pl;
 
+	rcu_read_lock();
+
+	pl = rcu_dereference(pcs->phylink);
 	if (pl)
 		phylink_link_changed(pl, up, "pcs");
+
+	rcu_read_unlock();
 }
 EXPORT_SYMBOL_GPL(phylink_pcs_change);
 
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index a7b6294cc4a0..27515d0bc57e 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -494,7 +494,7 @@ struct phylink_pcs_ops;
 struct phylink_pcs {
 	DECLARE_PHY_INTERFACE_MASK(supported_interfaces);
 	const struct phylink_pcs_ops *ops;
-	struct phylink *phylink;
+	struct phylink __rcu *phylink;
 	bool poll;
 	bool rxc_always_on;
 };
-- 
2.55.0


