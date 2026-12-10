Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 364C060A262A
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 14:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MxW2xjhE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dpIxpkPU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cvsi420LyhZ4uEHZRk36XBe2iZkbb3GP1ZpiPo5svGE=; b=MxW2xjhEFcfk5k
	hEfeA9jlSfA/sL+5VcKH8RJGtPS0/it3/DbS/VFzNlcUf+JoF10dyhXGEYj4Yr+Fz1Z0SWhhTX1n1
	6v0V7+AH4bH8JtgdklZGwNqKwmSMJDgGdv2RYk44KvT4EdffJ13BIoPLzfR9/ZVGOYVdt7yzYCi9d
	NSPaJe2JfG7eTCFb+CA+ZqPJb5CvK0JE2kv5wskZP4U+FQDh9nkGt+X5KdeiE4xrwgsXxCbHt24Z9
	QNyM4FAw1L7TRBvMYzcmd13fAtYQw19PZPMbxdPQnTk8zPzv8D1wQeySi6iFC+6+H4wingL0C7Tqh
	3t5GfDx/5z1m8ULVCyHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbelN-0000000FNsc-3V95;
	Thu, 10 Dec 2026 14:04:49 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbelG-0000000FNk9-2Y3M
	for linux-mediatek@lists.infradead.org;
	Thu, 10 Dec 2026 14:04:44 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so9354795e9.1
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 06:04:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911480; x=1797516280; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cvsi420LyhZ4uEHZRk36XBe2iZkbb3GP1ZpiPo5svGE=;
        b=dpIxpkPUtlHd0LEtW8hZvOFzzUKSbVM8cg3VKx/KHBnFsnf9+z0GowCqGi4rjD8EXy
         jnmvZFWgx6k3RrbCZDVCBH7Xzzi/Yu2dj3WlruwoSwXkfst+civ9ik9GyiXUVP6pUwA1
         aBVS6GZd3ReXaTvCybP+fJf1vCHvo04HXmywpTWy+aXLHDFWjndtfbRkKrwj0N1GM2/T
         9vQ7GZMIRhGHD1Tc9eeDx5kjL/xXA4P2XnUJYKfjiLO+lUlazc13Dkfxrx0odPkbFF8V
         il5P8smK4hZtiJBvzIWizDdnTXn+9rgKaNPqoPw4m5j3EfvhMlE0NsP6gcbFpGG328zo
         RxIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911480; x=1797516280;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cvsi420LyhZ4uEHZRk36XBe2iZkbb3GP1ZpiPo5svGE=;
        b=xoUzZA2tlJyHC9JW2DES//wKC/99HWIYPp31uWisSxTrffvrfAF+mFZj102y/3pQ7i
         xAM3NiQgcLntttRokZ5i2FzMP0/v7M6F5x2VFQq1iV9FAdYrR3TKJTeeHv/yLSFG0hjU
         uDWMEHfNqVwSJMkxFXNXkrMVYfXF+wgttM5EMZiw7bQsiSBk3iLd1ek6wICrx+83iCOH
         kvEZr0/hF7A8cxYVE9WcZ277CISjgrdZgkHaMzsmAZo0KrKxfShNN7GKTjYyKhNwyH3U
         OizTctcNlZcq1EOUKbwtpLH4lye2P/dhkN4pcBq+RDTqFC1AISnHPmTJk1Lmy6uJ+8Pt
         H4bQ==
X-Forwarded-Encrypted: i=1; AL+hErFu0HwJbLCoxAkQJG4a05d9uTg6E+mupLOBpTrFHDjUWyajhWpLoRS6zOR/xuwuLoMPChLpqwOrvyKNFfqvVw==@lists.infradead.org
X-Gm-Message-State: APuU4Z8PMRfZJlf1N4N8B+SV+LI+SwjFNJeoJq5xsUIKtc8y+sQFIbuy
	L6kImfpA4QM+E7KbOVRK8LaDEPgd6j/3y/Ww2hv3Ct1GBlxGhPLMUzMj
X-Gm-Gg: AZFdTZeGpFPVKYHRJJjli09ZfgEKkle3Hb4/9mto2zxEQwRD1odGIbaZXWJhQM5vq6b
	OmK5/oOPqtnT7BjQPs8KaiyckyhiYCm6ZiOFvOVB9Xg3pRXiX8kNwcQbpDXqX1dfksngZUcS4aZ
	Z0fa4+vjObdBOOvKaDNHjKZnJB8H0v9IDj4IEwmh8YNc/6U8EAWgPDD5vXJZKdK0U2tUuPC0mjD
	18RTak0lHAsvzTRj9jnPxJIsy+8KB9l5y9AomZdiNlr+aetsIM3fNyQp4Sjb3JZRMaZfrlqWl4V
	B6sGLKfqPsjkTlj3/L/djX9C/qvujobV7XQJ/sPQ3qXWSx4DIWCLaPxIiRn/DhbNSajltT8SEDa
	VyC2kobxmB3AmfpjhYdZYn4Tks/rSsmh53ccM5ZJSuO3Gxjvh1eiaNFoK02Cct0V1hbbm84mDMK
	rvSXaSLA1lwtwpmi6pPuU12u+wsAbnLbrQdJu5xQZAxCVnuDcHYDhECT4RfpL5EfKewZ3lorJLz
	pLv2aAQJ1VHuoJKGhOzZ2Xca/qCtM47LlDM4PPD+mJAxTEOfBTmJquWpUBl+w2R6yo8JSS2LejY
	m0X6pSFZ8ZRChBz3hhjCHaaWvzdQET03NqHepaNTNvmi0Zj+cnWzo0eSaRIw7MW+pggPubhaatw
	M8mP0jcFRO8vTQG2Z8iVhzutqVtT2I1NL3cQk+h3C6KtBv5scVXWTZd4=
X-Received: by 2002:a05:600c:46d4:b0:4a2:526b:d40f with SMTP id 5b1f17b1804b1-4bc19d0b4fdmr55680855e9.0.1796911479540;
        Thu, 10 Dec 2026 06:04:39 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c75sm54045965e9.3.2026.12.10.06.04.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:04:38 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Thu, 10 Dec 2026 15:04:18 +0100
Subject: [PATCH net-next v26 01/15] net: phylink: make PCS phylink instance
 access RCU protected
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-phylink-generic-pcs-v26-1-5d6de3c16e33@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4347; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=A6J8GQtUmtXlj3MvqzRMhwkec4DoOH82bXezT95qxSQ=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrGrFvyyjxS4ooE8g/uFXdzv3cbIE74Mi81vkAu
 S59SVTHfuKJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCaxqxbwAKCRCsAB0Jrb/q
 120cCAClt7qBpcTkl79rSTKiSq1UpPCxgKCUKCUqmI8kINWa3XH0W8VOjz8cZEumemObMWKp9Xm
 M2CVoEX9vpUDqmPbtWy0hQNxEj7YK/Iy+1OJbTBs28TIw1zhHRHmWiKmeVlYaGLhg4Ys6UqiCtp
 HXoKKggWtI6xJe2V34MYNOfgLFPBN2ZpAEJKbIls6phdfdnMAVF1HQTBqpWNJJuUHSKcIj/bLsk
 N1jrODaAa3ilNpkhp9WyonOHuUFbVSjnqJB+v6INy0/2eqMeKd3+JyJKMcqQS3Zhb9L5AKLLVUj
 ok/5fAeiVFzP4n5ORS+Ef+Ag9e+leaUrgn68p9PGieHraUSu
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_060442_890162_D1CCCD66 
X-CRM114-Status: GOOD (  19.72  )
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
index 6b6c521f7b35..d53b60ef4b1f 100644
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
+	 * Wait for readers that may have obtained this phylink through
+	 * a PCS while phylink_major_config() was clearing the association.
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


