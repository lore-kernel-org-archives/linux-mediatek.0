Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70FBE606A69C
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 23:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HwRVWgDP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nsoe1wsn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vCSuUob2CmrulIg2RJ/lSsNcM4UPBQNq7Qom6HmGy38=; b=HwRVWgDPlqGUQ6
	s8QvgFseydiKjkvjrAHwt1eMuENx4i2qn02FFJbQhLH+qWf7MeA/CZhA+g4gpSDXCgrYzf+KiQ2zc
	MLUd4hTGlUWeQeMKiqKbGPq8iL9NuZVDQlc/cyP1Ghr/qE4iQGNfoZERgBFM2+NqW7Y2s5mygcS+F
	triZHGaucGbtOiybjkMXFmtiPIRGcweRs7a+RMBx4d3NXM/Ggb6C70jpK15rAwTUuchBHDUOHFAas
	T3a9VsObY6MivKwqzmkF6F+BbgZ2g1XnCzvicXWQ6oOgEucSpuR0BNXqAd8QrxVpvsxMGEUmMcnkl
	yc6Z7XTR6KYeEibG6qtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXnyV-00000002ZPT-2rdE;
	Sun, 29 Nov 2026 23:06:27 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXnyQ-00000002ZM0-3x3P
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 23:06:25 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so6193063f8f.2
        for <linux-mediatek@lists.infradead.org>; Sun, 29 Nov 2026 15:06:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795993581; x=1796598381; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vCSuUob2CmrulIg2RJ/lSsNcM4UPBQNq7Qom6HmGy38=;
        b=Nsoe1wsnCemo9DcuDDsu4/vnlcSP/7bJsNBhNVKurDrt3ishkz/59psQQ6Z/qLg+fq
         HpPJEvoIfOx1tiKTnmkxGXLUf2wkR3MsmowtQdQcSjnj15+r+pFOYntkAYmNKOMMSz4E
         17g/S/kumW3qImdPLN9OCZwi620/sVUtE4NmfNPQxC8cZw5+yi3zN9nkzO3hFAGStdet
         r1lYComxelvYfz98MqMF+2CqJtJoWkm9ogGaPizHSoZ07igclomF9lxQxaAeUKPse7Jh
         r1FlJNBvhHjfhJVQUQP4YvR8NAtsw84MZ0ZNltbIMi8eRZwjdJCK4FUui6Z6Kaew6ugp
         k+FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795993581; x=1796598381;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vCSuUob2CmrulIg2RJ/lSsNcM4UPBQNq7Qom6HmGy38=;
        b=Ezg2QxK50dt3tJeicjFHb7y5MKfYtf321i7Cld7wCdPHpZlZXn7n568Ex4NTmbCp8e
         tI13mb/HalBrdy8PCh2XRs62Lkdu/ui7yuoH7zpIvFrmvVZJhrZhnN14Zx2NrDDPzX8r
         +OLL+xnbmBw/0kI+db6qmPtjZGudRkGdT5y4cgG4Htj5FFUuguhPtgANcMHuHguUj52X
         rNh5587hVV2gzwTNZfms9dhtjWlYg3RoitYc6hlcVQ/BFaECNiQWBKfghQFXEvujlKfa
         d9k8OnOy79XMK8mZJjuK8qcJNzAatoFfg/6SbMuAqQINEWn/Bj4egq54xIW6pjRU2kXG
         epSA==
X-Forwarded-Encrypted: i=1; AL+hErH7r0GnzvUSJVK8QsyGCxqd3r+6CwpuLXAfPydzT7ydgf9iRerwW+peMfOnubrk9yJKuSb+Ba9lsHbetqCN+w==@lists.infradead.org
X-Gm-Message-State: APuU4Z+yxqzeQKphO9cJ8nU0k5IRtUmwuCd4tg2cU+4TQXAe+T14hp2r
	QXd0VmitRNeam3eSBtXRP7mHRFcNDSFaWiVt4fp8WLFtw7icsRjIV4z3
X-Gm-Gg: AZFdTZcfxtM0AFsqt0Z1Nbq/2LiY5fzTKeQrmfrP5yXP5DOgI21xCriVld9OE87qRHL
	JU91z18zJNlNH/NfAV7A7628qZn5J6fH3xwrJ1b8oumkjQqvDU48Kj1oMY2XAq+EhTXK/Ij7GhE
	C6ae4EwNXNTsGoQeW6ltgHbCB0ldCb+yyisXJ9ez0+Tr3GTyl33CkW96yjR69RjEq24BIpzKAPI
	5QSYv04FqyEuPaFJrLdLEy6kZ4ACeZTuU+c0wGxgGry5xVQdzPDGMqyrCbzWoon7tp2uQW4twvy
	rNQNp3MAtkcW26xVI/8OSWk1o4eJkInaDlmjQd6lJPkOZjEulImSsLQtykvtANuyHlpTwXU8L3W
	fCpV48XNyiF9pfDFvFertqB7XrfyIBH27v8pqZ+4mw7tiBFJTNLIgsU12l0Cp0acWlqri3cQMiu
	tMIFXZCIvjuUfR8F+rjBWb6m7DlfjAy2JAXSvudsZDuiH3+HRx7p2YyYZ8UaPVpdhQ9MAOuWEaI
	+jOM5XApXAn+fYPSom7xxuuQjy9SwmNRiz6SgqYVnnpakZZOYIndoVxx3l/1UxH6rpx5rErRGdJ
	acBj6iCl8CwhYkWplMU9a6IJ+89gh6u21lbsfdlPsNBpcWeKbCJoneFi34nAbHEZjQdzcqO0s15
	ThXfmbpyUt1ovNYevUg==
X-Received: by 2002:a05:6000:2401:b0:4b4:2ce4:6dc4 with SMTP id ffacd0b85a97d-4b42ce46e8amr44931257f8f.48.1795993580865;
        Sun, 29 Nov 2026 15:06:20 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm58448894f8f.56.2026.11.29.15.06.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:06:20 -0800 (PST)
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
Subject: [PATCH net-next v23 01/15] net: phylink: make PCS phylink instance access RCU protected
Date: Mon, 30 Nov 2026 00:05:31 +0100
Message-ID: <20261129230558.612526-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261129230558.612526-1-ansuelsmth@gmail.com>
References: <20261129230558.612526-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_150623_007599_A0D2609B 
X-CRM114-Status: GOOD (  17.75  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
index d1f1142a98a4..d736604b86f4 100644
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


