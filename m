Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488FB606A330
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 12:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1qseJvwS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zpg+CJ2z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wI6JPkEdp1y1uRMg8Dr5l2+IFLNyHrpPphD1tkuJHAI=; b=1qseJvwSyZqeff
	1AxPhX8h+cEbIhfkXbLhPd/5ngNFi+HhZaizxpqZwP3f4DV8bzNpX8b3i1pWLNp8QssQIxlDNIrez
	lFRcI68mHBE9NbHK2q1SEnXtFqARNAOmO07yANfoGymY/InWVmAzkieVmzihS5sWdds7ujQCn0N2c
	ca2ugaT7oIL3V5LYXMWsmlJev6cXi6LoXhvEmmRsllpqOuv32MfcJIR1U2ueNuR8PwlRQmHDIDrJu
	ZObLYnNvwNlFZTQkH4BDk4+bLr4yIYmADVN51rjG/xNUpLuqRcScqsOEYJGxJ5ay0iCUnn+aBOi8s
	gMAZz9Iw3SJIKb5uKW5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdMW-0000000F0UH-3hfN;
	Thu, 10 Dec 2026 12:35:04 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdMO-0000000F0Lu-3TKC
	for linux-mediatek@lists.infradead.org;
	Thu, 10 Dec 2026 12:35:00 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-491846221ffso1950685f8f.3
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 04:34:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906095; x=1797510895; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wI6JPkEdp1y1uRMg8Dr5l2+IFLNyHrpPphD1tkuJHAI=;
        b=Zpg+CJ2zyHRov+IuSO+1KEfJjC3uOznz7aAjcyQiO3CUJnFAtngUEIdsRx8XLX1G79
         BBlNKLcwgy9Z1BW0OJSpdd13SZ7mPgN3JQBsFTbXypD1uCd5AZq7KXI9tP8yglT+BKRg
         LK3W4WIf84sqitkmh8tYyZ6J5eziim3nZ7pepkjkBo8qWnbaOadmxmMjlbqn6o/c1R1Z
         3ozH8uxYvdk2FaUZu4TNEOdPlo0xve2S5uJFA3jVmMEm0mMbnp07fadKydmp3Ts1zmFl
         wlneeFNy/DXyP620PBtGsNQkx0r4DVwdTRYXM4y197+55rWPdehPojkwhfSE2lAwthO7
         8diQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906095; x=1797510895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wI6JPkEdp1y1uRMg8Dr5l2+IFLNyHrpPphD1tkuJHAI=;
        b=iVHW9y/NxJAk7EK4HOh/O+ni7y1uI0L5cYXYLGLPEHnW+m1vbJ3eEn+DFrItfV1Bs9
         YqQDUxx4a07x9i4FOYkaeS+Vqsen9At7FwNrX4BcsUfALE7k+HnVW4IgL7Ldw0aN6xAh
         FyG7zR/jD9ayPc80rjNQ4AcVYZFKaW/b0Kz5MVX++UBva2VKHrbWjF0186+wXARKQ/T+
         SuEIAA+mXIZASktiovyAU77XY5PCJp0D1V8PYcHaaay8GppiTtt1hVe23eaJzMSR2bPP
         GWTPdXM0wDkA4DDJgW+6SRGmk1kEix0G8722eFapsxVwLIQexO5PdmXqh4sc+HJOXqzI
         ADDg==
X-Forwarded-Encrypted: i=1; AL+hErGu9fePK81Zo0CjZ9332o/YjKgGwnrVQCMBPWz9lfdv5nyzZ6ulAcbrtnblW0gfEEoRD9QHRJcjOL120GAmzA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEjWCSEmy+rarNP84a7xUiQf6eFsJrq61ZqlFVl3DWItDzjjE2i
	+0DvQqU9rxug232fGocxhiW6gBVniI9Jj3ux8DN6GWY7zATS11zuW/WJ
X-Gm-Gg: AZFdTZegqXNFRQKVRKnNJoDvziwdfm3UHUuOIZd0G2lD9HvI3lZ9pVLbQoC6jbHoljt
	aol0Rxymi/b/Oo6Cm1o2Yar1PrRUrJ5nTIVkGK7UFrKBqou0QljVuv69RvG2HX5QByc1uFGl+54
	kyCOH7gjoGF0+mzLZ4qoVroM3R1DjcoeihDLLZ5nr9ppCA+l/ROWa04DlheBJ/WHUPRHKgITuyu
	PtUaIaQve9Zrf3VeVh2WckewY9kdhHFxh9VXICcWHMx1wglvnYnjVbTYeNHMXPi7n/ieBGwq1c1
	Q0XLuZ1FbAG3bbb09VrHo1V0FW/lPrx95HHoMn1hS1UyWDO7imGDoD4WoUJHjYadJ9LjLa1qfF8
	R3vsdCcfzgLrK7XYW4FR1wHOJFtSLJuGzw//69smwJ/tQlf7lC3U+DvzpoEQzWAPW2HPieEvmsC
	qysI0euKTRN5V+wvN5BA59moUAT+0D7ZZ/aGXOJlP3A9qO9YG7oo5VEX7+twLDOXFDkV3C7dCt/
	ieBRvq3d3NKjOzKGa0w1kvLAfrH2hy5vesVqQKI+ro1nCxxW8XXO2DG4wTc7OGFrM265b+BS2A6
	QWO7SEjHc+7VytpLCoeKxV+UGrYK8clNTxnRmUkBr2Kjwh5xGofjWKcoS0dtIWugjSqOjPCKMYA
	SK4TwG/c7wvRQ1FwGG0QynmPd9qUJDKapSQ==
X-Received: by 2002:a05:6000:2c04:b0:48d:ed0a:e064 with SMTP id ffacd0b85a97d-4e04b781d3amr10535069f8f.24.1796906094761;
        Thu, 10 Dec 2026 04:34:54 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e1b6e4e628sm5042867f8f.24.2026.12.10.04.34.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:34:54 -0800 (PST)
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
Subject: [PATCH RESEND net-next v25 01/15] net: phylink: make PCS phylink instance access RCU protected
Date: Thu, 10 Dec 2026 13:34:28 +0100
Message-ID: <20261210123444.1105789-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210123444.1105789-1-ansuelsmth@gmail.com>
References: <20261210123444.1105789-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_043456_974730_927D3DEB 
X-CRM114-Status: GOOD (  19.81  )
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
synchronize RCU to wait for any in-flight phylink_pcs_change() calls,
even if phylink_major_config() already cleared the association.

Conditional RCU synchronize logic is used to handle case where a PCS is
not used by tracking the RCU state for the phylink instance.

Fixes: 24699cc1ff3e ("net: phylink: add support for PCS link change notifications")
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phylink.c | 32 +++++++++++++++++++++++++++++---
 include/linux/phylink.h   |  2 +-
 2 files changed, 30 insertions(+), 4 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 030330a5c373..479ae87d2daa 100644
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
@@ -45,7 +46,10 @@ struct phylink {
 	struct net_device *netdev;
 	const struct phylink_mac_ops *mac_ops;
 	struct phylink_config *config;
+
 	struct phylink_pcs *pcs;
+	unsigned long pcs_rcu_state;
+
 	struct device *dev;
 	unsigned int old_link_state:1;
 
@@ -1240,6 +1244,13 @@ static void phylink_pcs_neg_mode(struct phylink *pl, struct phylink_pcs *pcs,
 	pl->act_link_an_mode = mode;
 }
 
+static void phylink_pcs_clear_phylink(struct phylink *pl,
+				      struct phylink_pcs *pcs)
+{
+	rcu_assign_pointer(pcs->phylink, NULL);
+	pl->pcs_rcu_state = start_poll_synchronize_rcu();
+}
+
 static void phylink_major_config(struct phylink *pl, bool restart,
 				  const struct phylink_link_state *state)
 {
@@ -1295,10 +1306,10 @@ static void phylink_major_config(struct phylink *pl, bool restart,
 		phylink_pcs_disable(pl->pcs);
 
 		if (pl->pcs)
-			pl->pcs->phylink = NULL;
+			phylink_pcs_clear_phylink(pl, pl->pcs);
 
 		if (pcs)
-			pcs->phylink = pl;
+			rcu_assign_pointer(pcs->phylink, pl);
 
 		pl->pcs = pcs;
 	}
@@ -2070,6 +2081,7 @@ struct phylink *phylink_create(struct phylink_config *config,
 	if (!pl)
 		return ERR_PTR(-ENOMEM);
 
+	pl->pcs_rcu_state = get_completed_synchronize_rcu();
 	mutex_init(&pl->phydev_mutex);
 	mutex_init(&pl->state_mutex);
 	INIT_WORK(&pl->resolve, phylink_resolve);
@@ -2157,6 +2169,15 @@ void phylink_destroy(struct phylink *pl)
 	if (pl->link_gpio)
 		gpiod_put(pl->link_gpio);
 
+	if (pl->pcs)
+		phylink_pcs_clear_phylink(pl, pl->pcs);
+
+	/*
+	 * UWait for readers that may have obtained this phylink throug
+	 *  a PCS while phylink_major_config() was clearing the association.
+	 */
+	cond_synchronize_rcu(pl->pcs_rcu_state);
+
 	cancel_work_sync(&pl->resolve);
 	kfree(pl);
 }
@@ -2621,10 +2642,15 @@ EXPORT_SYMBOL_GPL(phylink_mac_change);
  */
 void phylink_pcs_change(struct phylink_pcs *pcs, bool up)
 {
-	struct phylink *pl = pcs->phylink;
+	struct phylink *pl;
+
+	rcu_read_lock();
 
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


